{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    # Core + graphical system modules
    ../common/system/graphical.nix

    # For a headless server use base.nix instead:
    # ../common/system/base.nix

    # Compositor support (matches `compositor` in settings.nix)
    ../../modules/desktop/compositors/system.nix

    # Drivers (pick one if needed)
    ../../modules/drivers/amd.nix
    # ../../modules/drivers/nvidia.nix

    # Virtualization (GUI tools included)
    # ../../modules/virtualization/virtualization.nix
    # ../../modules/virtualization/libvirtd.nix
  ];

  # Host-specific system packages
  environment.systemPackages = with pkgs; [
    # Add system packages here
  ];
}
