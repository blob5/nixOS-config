{ hostSettings, lib, ... }:
{
  imports =
    lib.optional (hostSettings.compositor == "hyprland") ./hyprland/hyprland.nix
    ++ lib.optional (hostSettings.compositor == "niri") ./niri/niri.nix;
}
