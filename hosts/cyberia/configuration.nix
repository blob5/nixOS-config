{ config, pkgs, ... }:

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

    ../../modules/desktop/compositors/system.nix

  ];

  environment.systemPackages = with pkgs; [
    xwayland-satellite # For XWayland support
  ];

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

  programs.virt-manager.enable = true;

  # The NixOS release this host was installed with. Controls a handful of
  # backwards-compatibility defaults; only change it when deliberately
  # migrating defaults between releases.
  system.stateVersion = "26.05";
}
