# modules/services/nixos/openrgb.nix
{ pkgs, ... }:

{
  # Required for i2c access by OpenRGB
  boot.kernelModules = [
    "i2c-dev"
    "i2c-piix4"
  ];
  services.udev.packages = [ pkgs.openrgb-with-all-plugins ];
}
