{ config, pkgs, ... }:

{
  imports = [
    ## Hardware configuration
    ./hardware-configuration.nix

    ../common/system/graphical.nix

    ../../modules/desktop/compositors/system.nix

  ];

  environment.systemPackages = with pkgs; [
    obsidian
    nautilus
    kdePackages.ark
    kdePackages.gwenview
  ];

  services.thermald.enable = true;
  hardware.enableAllFirmware = true;
  services.libinput.enable = true;

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
    ];
  };

  # The NixOS release this host was installed with. Controls a handful of
  # backwards-compatibility defaults; only change it when deliberately
  # migrating defaults between releases.
  system.stateVersion = "26.05";
}
