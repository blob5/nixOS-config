# Navi mpv stack: Anime4K shaders + MVUtensils frame interpolation.
# Imported only by hosts/navi/home.nix (the dedicated-GPU host); the other
# hosts ship a plain mpv from their own home.nix.
#
# Interpolation: MVUtensils on CPU (AVX2 build), toggled on/off with `i`
# (see scripts/interp-switch.lua). It is smooth in every state on the
# 240 Hz panel, including fullscreen under VRR, and leaves plenty of GPU
# headroom for Anime4K.
#
# Architecture notes (see also README.md in this directory):
#   - mpv.conf carries no `vf` line on purpose; the filter is defined in
#     scripts/interp-switch.lua only, so its parameters cannot drift.
#   - interpolation.vpy is the single interpolation script and loads the
#     MVUtensils plugin linked below by Home Manager.
{ pkgs, ... }:
let
  mpv-with-vapoursynth = import ../../packages/home/mpv-with-vapoursynth.nix pkgs;
  vapoursynth-mvutensils = import ../../packages/home/vapoursynth-mvutensils.nix pkgs;

  mvutensils-plugin = "${vapoursynth-mvutensils}/lib/vapoursynth/mvutensils.avx2.so";
in
{
  home.packages = [
    mpv-with-vapoursynth
    pkgs.vapoursynth # vspipe, for testing .vpy scripts outside of mpv
  ];

  home.file.".config/mpv/mpv.conf".source = ./mpv.conf;
  home.file.".config/mpv/input.conf".source = ./input.conf;
  home.file.".config/mpv/interpolation.vpy".source = ./interpolation.vpy;

  xdg.configFile."mpv/scripts/interp-switch.lua".source = ./scripts/interp-switch.lua;

  xdg.configFile."mpv/shaders" = {
    source = ./shaders;
    recursive = true;
  };

  # VapourSynth plugins: MVUtensils (AVX2 build, explicit load in
  # interpolation.vpy) and BestSource (the source filter, autoloaded via
  # vapoursynth.conf).
  home.file.".local/lib/vapoursynth/libmvutensils.so".source = mvutensils-plugin;
  home.file.".local/lib/vapoursynth/bestsource.so".source =
    "${pkgs.vapoursynth-bestsource}/lib/vapoursynth/bestsource.so";

  xdg.configFile."vapoursynth/vapoursynth.conf".text = ''
    AutoloadSystemPluginDir=true
    SystemPluginDir=${pkgs.vapoursynth-bestsource}/lib/vapoursynth
  '';
}
