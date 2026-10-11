{ ... }:

{
  imports = [
    ## Hardware configuration
    ./hardware-configuration.nix

    ../common/system/base.nix

    ## Services
    ../../modules/virtualization/virtualization.nix

    ## Drivers
    ../../modules/drivers/amd.nix

  ];
  networking.firewall.allowedTCPPorts = [ 19400 ]; # for hyperion
}
