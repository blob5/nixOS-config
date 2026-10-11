{
  system = "x86_64-linux";
  hostname = "cache";
  role = "laptop";
  timezone = "Europe/Amsterdam";
  locale = "en_US.UTF-8";
  stateVersion = "26.05"; # NixOS and Home Manager compatibility defaults
  grubVersionLabel = "25.11"; # cosmetic label shown in the GRUB boot menu
  fileSystemCreationDate = "21 November 21:44:02 2024";
  compositor = "niri";
  gpgkey = "56C537693D9CD600";
  cudaSupport = false;
  cpuVendor = "intel";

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
      "syncthing"
      "libvirtd"
      "kvm"
      "input"
      "i2c"
      "dialout"
    ];
    sshAuthorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMsCampY/bxZa3GuirZUoQf7PhvnaWZOsekcBLaGTWps 101657201+blob5@users.noreply.github.com"
    ];
  };

  # This is mostly used to reference the location of the source files outside of the Nix store
  # For example, the nh flake path in CLI-tools.nix
  flakeRoot = "$HOME/.config/nixos";

  bootloader = {
    efiSupport = true;
    device = "nodev";
  };
}
