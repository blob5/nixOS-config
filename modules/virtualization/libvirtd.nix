# Base libvirt/QEMU support without the desktop management tools. Imported by
# the full virtualization module (virtualization.nix) and by headless hosts
# that only need the daemon.
{
  lib,
  userSettings,
  ...
}:

{
  # libvirtd, kvm, and input are already provided by host settings; only add
  # the GPU groups required for passthrough and Looking Glass.
  users.users.${userSettings.username}.extraGroups = lib.mkAfter [
    "video"
    "render"
  ];

  # Needed for libvirt guest-to-guest communication.
  networking.firewall.checkReversePath = "loose";

  # Overcommit hugepages instead of statically reserving them, so the memory
  # is only used while VMs are actually running.
  boot.kernel.sysctl."vm.nr_overcommit_hugepages" = 1024;

  virtualisation = {
    libvirtd = {
      enable = true;
      firewallBackend = "nftables";
      qemu = {
        runAsRoot = true;
        swtpm.enable = true;
      };
    };
    spiceUSBRedirection.enable = true;
  };
}
