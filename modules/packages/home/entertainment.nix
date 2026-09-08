{ inputs, pkgs, ... }:
let
  mpv-unwrapped-with-vapoursynth = pkgs.mpv-unwrapped.override {
    vapoursynthSupport = true;
    alsaSupport        = true;
    pulseSupport       = true;
    pipewireSupport    = true;
  };

  mpv-with-vapoursynth = pkgs.mpv.override {
    mpv-unwrapped = mpv-unwrapped-with-vapoursynth;
    scripts = with pkgs.mpvScripts; [
      modernz
      mpris
    ];
  };
in
{
  # EXPORT THE CUSTOM MPV TO OTHER MODULES
  _module.args.customMpv = mpv-with-vapoursynth;

  home.packages = with pkgs; [
    mpv-with-vapoursynth
    ffmpeg
    vapoursynth
    vapoursynth-mvtools
    vapoursynth-bestsource
    chafa
    ani-skip
    ani-cli
  ];
}
