{
  system = "x86_64-linux";
  hostname = "core";
  role = "server";
  timezone = "Europe/Amsterdam";
  locale = "en_US.UTF-8";
  stateVersion = "26.05"; # NixOS and Home Manager compatibility defaults
  grubVersionLabel = "25.11"; # cosmetic label shown in the GRUB boot menu
  fileSystemCreationDate = "25 August 18:10:04 2025";
  compositor = "";
  gpgkey = "D0B3D754796436E2";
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
