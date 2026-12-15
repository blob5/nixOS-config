{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Note: mpv is intentionally not listed here. The navi stack ships
    # mpv-with-vapoursynth via programs/anime4k (Anime4K + interpolation);
    # every other host adds a plain mpv in its own home.nix.
    ffmpeg
    chafa
    ani-skip
    ani-cli
  ];
}
