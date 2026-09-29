{ hostSettings, lib, ... }:
{
  programs.hyprland = lib.mkIf (hostSettings.compositor == "hyprland") {
    enable = true;
    withUWSM = true;
  };

  programs.niri.enable = lib.mkIf (hostSettings.compositor == "niri") true;
}
