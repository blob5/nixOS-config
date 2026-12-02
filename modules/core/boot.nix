{
  config,
  pkgs,
  lib,
  hostSettings,
  ...
}:

let
  cpuVendor = hostSettings.cpuVendor;
  isGraphical = hostSettings.role != "server";
in
{
  boot.extraModulePackages =
    with config.boot.kernelPackages;
    lib.mkIf (cpuVendor == "amd") [ zenpower ];

  # Graphical boot splash; skipped on the headless server.
  boot.plymouth = lib.mkIf isGraphical {
    enable = true;
    theme = lib.mkForce "dark_planet";
    themePackages = [ pkgs.adi1090x-plymouth-themes ];
  };

  boot.loader = {
    efi.canTouchEfiVariables = hostSettings.bootloader.efiSupport;
    grub = {
      useOSProber = true;
      enable = true;
      efiSupport = hostSettings.bootloader.efiSupport;
      device = "${hostSettings.bootloader.device}";

      configurationLimit = 5;

      minegrub-world-sel = {
        enable = true;
        customIcons = [
          {
            name = "nixos";
            lineTop = "NixOS (${hostSettings.fileSystemCreationDate})";
            lineBottom = "Survival Mode, No Cheats, Version: ${hostSettings.grubVersionLabel}";
            imgName = "nixos";
          }
        ];
      };
    };
  };
}
