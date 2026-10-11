{ pkgs, ... }:
let
  mpv-with-vapoursynth = import ./mpv-with-vapoursynth.nix pkgs;
in
{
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
