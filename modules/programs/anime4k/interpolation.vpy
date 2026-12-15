# ~/.config/mpv/interpolation.vpy
#
# Real-time frame interpolation for mpv's VapourSynth wrapper (MVUtensils, CPU).
#
# mpv injects these globals when it evaluates the script:
#   video_in       the decoded clip
#   container_fps  fps reported by the container (0 when unknown)
#   display_fps    current display refresh rate (0 when unknown)
#
# Policy:
#   - Target output fps is display_fps / 2 while it stays >= 75 fps
#     (120 fps on a 240 Hz screen: exactly 2 vsyncs per frame, so pacing is
#     even and video-sync=display-resample barely has to resample audio).
#     MAX_TARGET_FPS caps it; scale back later by lowering that constant
#     (e.g. Fraction(80) on 240 Hz = 3 vsyncs per frame, ~33% less CPU).
#     If display/2 would fall below 75 fps the target is 96 fps instead.
#   - Sources already at/above the target, or with no usable fps, pass
#     through untouched: zero CPU work and full bit depth (no 8-bit step).
#   - Sources >= 30 fps (48 fps anime) use a cheaper analysis tier: motion
#     between adjacent frames is half as large, so pel=1 + luma-only block
#     matching is visually equivalent while roughly halving the per-frame
#     cost. This is what keeps 48 fps sources from falling behind real time.

import os
from fractions import Fraction

import vapoursynth as vs
from vapoursynth import core


def log(msg):
    with open('/tmp/vapoursynth-debug.log', 'a') as f:
        f.write(f'{msg}\n')


# --- tunables ---------------------------------------------------------------
MAX_TARGET_FPS = Fraction(120)   # cap for the refresh-aware target
FALLBACK_FPS = Fraction(96)      # used when display/2 < 75 or display unknown
FAST_TIER_MIN_FPS = Fraction(30)  # cheaper analysis tier for high-fps sources
# -----------------------------------------------------------------------------

log('=== mvutensils interpolation script started ===')

# MVUtensils: loaded explicitly (home-manager links the AVX2 variant for
# Navi's Zen 3 CPU to ~/.local/lib/vapoursynth/libmvutensils.so).
mvutensils = os.path.expanduser('~/.local/lib/vapoursynth/libmvutensils.so')
if os.path.exists(mvutensils):
    core.std.LoadPlugin(mvutensils)
    log(f'Loaded MVUtensils from: {mvutensils}')


def target_fps():
    """display/2 while within [75, MAX_TARGET_FPS], else 96."""
    if display_fps:
        half = Fraction(display_fps).limit_denominator(12000) / 2
        if half >= 75:
            return min(half, MAX_TARGET_FPS)
    return FALLBACK_FPS


def passthrough(reason):
    log(f'passthrough: {reason}')
    video_in.set_output()


clip = video_in
log(f'video_in: {clip.width}x{clip.height} {clip.format.name}')

# --- source fps -------------------------------------------------------------
src_fps = None
if clip.fps_num and clip.fps_den:
    src_fps = Fraction(clip.fps_num, clip.fps_den)
elif container_fps:
    # mpv sometimes only provides the container rate; rationalize it.
    src_fps = Fraction(container_fps).limit_denominator(1001000)
    clip = core.std.AssumeFPS(
        clip, fpsnum=src_fps.numerator, fpsden=src_fps.denominator
    )
log(f'source fps: {src_fps}')

dst_fps = target_fps()
log(f'target fps: {dst_fps} (display_fps={display_fps})')

if src_fps is None:
    passthrough('no usable fps from clip or container')
elif src_fps >= dst_fps:
    passthrough(f'source {src_fps} >= target {dst_fps}')
else:
    # Declare source color properties before the 8-bit conversion.
    clip = core.std.SetFrameProps(
        clip,
        _Matrix=1,      # BT.709
        _Transfer=1,    # BT.709
        _Primaries=1,   # BT.709
        _ColorRange=1,  # limited
    )
    clip = core.resize.Bicubic(
        clip,
        format=vs.YUV420P8,
        matrix_s='709',
        transfer_s='709',
        primaries_s='709',
        range_s='limited',
    )

    fast = src_fps >= FAST_TIER_MIN_FPS
    log(f'analysis tier: {"fast (pel=1, luma-only)" if fast else "quality (pel=2)"}')

    # MVTools' default analysis used search=4 (hexagon in the old numbering);
    # the fast tier used search=2 (the old logarithmic/diamond search).
    # MVUtensils dropped old modes 0/1 and renumbered the rest by -2, so
    # those map to search=2 (its default) and search=0 respectively.
    # Super takes the same 16x16 blocks, with no overlap, as the old script.
    if fast:
        super = core.mvu.Super(clip, blksize=16, overlap=0, pel=1)
        vectors = core.mvu.AnalyseMany(
            super, search=0, chroma=False
        )
        clip = core.mvu.FlowFPS(
            clip, super, vectors,
            num=dst_fps.numerator, den=dst_fps.denominator,
            extramask=False,
        )
    else:
        super = core.mvu.Super(clip, blksize=16, overlap=0, pel=2)
        vectors = core.mvu.AnalyseMany(super)
        clip = core.mvu.FlowFPS(
            clip, super, vectors,
            num=dst_fps.numerator, den=dst_fps.denominator,
            extramask=True,
        )

    log(f'interpolation complete - output: {clip.fps_num}/{clip.fps_den}')

    # Reassert SDR metadata after MVUtensils.
    clip = core.std.SetFrameProps(
        clip,
        _Matrix=1,
        _Transfer=1,
        _Primaries=1,
        _ColorRange=1,
    )

    clip.set_output()
