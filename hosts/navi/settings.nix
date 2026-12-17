{
  system = "x86_64-linux";
  hostname = "navi";
  role = "desktop";
  timezone = "Europe/Amsterdam";
  locale = "en_US.UTF-8";
  stateVersion = "26.05"; # NixOS and Home Manager compatibility defaults
  grubVersionLabel = "24.11"; # cosmetic label shown in the GRUB boot menu
  fileSystemCreationDate = "24 March 18:17:35 2025";
  compositor = "hyprland";
  gpgkey = "037751D673C1EFF5";
  cudaSupport = false;
  cpuVendor = "amd";

  services = {
    docker.enable = true;
  };

  user = {
    username = "blob";
    name = "blob";
    homeDirectory = "/home/blob";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "wireshark"
      "libvirtd"
      "kvm"
      "input"
      "i2c"
      "dialout"
    ];
    sshAuthorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMsCampY/bxZa3GuirZUoQf7PhvnaWZOsekcBLaGTWps navi"
    ];
  };

  bootloader = {
    efiSupport = true;
    device = "nodev";
  };
}
