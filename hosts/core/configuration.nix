{ ... }:

{
  imports = [
    ## Hardware configuration
    ./hardware-configuration.nix

    ../common/system/base.nix

    ## Services
    ../../modules/services/nixos/restic.nix
    ../../modules/virtualization/virtualization.nix
    
    ## Drivers
    ../../modules/drivers/amd.nix

  ];
  networking.firewall.allowedTCPPorts = [ 19400 ]; # for hyperion

  # The NixOS release this host was installed with. Controls a handful of
  # backwards-compatibility defaults; only change it when deliberately
  # migrating defaults between releases.
  system.stateVersion = "26.05";
}
