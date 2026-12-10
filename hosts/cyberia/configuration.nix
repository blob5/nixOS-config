{ pkgs, ... }:

{
  programs.uwsm = {
    enable = true;
    waylandCompositors.niri = {
      prettyName = "Niri";
      comment = "Niri compositor managed by UWSM";
      binPath = "/run/current-system/sw/bin/niri-session";
    };
  };

  imports = [
    ## Hardware configuration
    ./hardware-configuration.nix

    ../common/system/graphical.nix

    ## Drivers
    ../../modules/drivers/amd.nix

    ## Services
    ../../modules/services/nixos/pia.nix

    ../../modules/desktop/compositors/system.nix

  ];

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

  programs.virt-manager.enable = true; # virt-manager to connect to libvirt on core
}
