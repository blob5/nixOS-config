{ pkgs, ... }:

{
  imports = [ ./libvirtd.nix ];

  # GUI tools for managing local and remote libvirt instances.
  programs.dconf.enable = true;
  programs.virt-manager.enable = true;

  environment.systemPackages = with pkgs; [
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    virtio-win
    win-spice
    adwaita-icon-theme
    qemu
    libguestfs
    looking-glass-client
    quickemu # quickly create optimized vms
  ];

  services.spice-vdagentd.enable = true;
}
