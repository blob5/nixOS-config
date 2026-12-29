{ ... }:

{
  imports = [
    ## Hardware configuration
    ./hardware-configuration.nix

    ../common/system/base.nix

    ## Services
    ../../modules/virtualization/libvirtd.nix

    ## Drivers
    # Since this machine has integrated graphics
    ../../modules/drivers/amd.nix

  ];
}
