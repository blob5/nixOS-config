{ ... }:

{
  imports = [
    ## Hardware configuration
    ./hardware-configuration.nix

    ../common/system/base.nix

    ## Services
    ../../modules/virtualization/libvirtd.nix

    ## Drivers
    ../../modules/drivers/amd-cpu.nix

  ];
  networking.firewall.allowedTCPPorts = [ 19400 ]; # for hyperion
}
