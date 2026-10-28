{
  hostSettings,
  inputs,
  lib,
  ...
}:

{
  # Map the flake registry to flake input
  nix.registry = lib.mkForce {
    nixpkgs.flake = inputs.nixpkgs;
  };

  # Ensure legacy tools like nix-env/nix-shell use the flake input
  environment.etc."nix/inputs/nixpkgs".source = inputs.nixpkgs.outPath;
  nix.settings.nix-path = [ "nixpkgs=/etc/nix/inputs/nixpkgs" ];
  
  # Restrict /etc/hosts to root-only read/write access (mode 0600).
  environment.etc.hosts.mode = "0600";

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [ "root" "@wheel" ];
    download-buffer-size = 52428800; # 50 MiB
    auto-optimise-store = true;
    substituters = [
      "https://cache.nixos.org"
      "https://cache.flox.dev"
      "https://nix-community.cachix.org"
      "https://hyprland.cachix.org"
      "https://noctalia.cachix.org" # noctalia shell
      "https://psysonic.cachix.org" # psysonic music player
      "https://cache.lantian.pub/lantian" # cachy linux kernel
    ];
    trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "psysonic.cachix.org-1:M9cQyQ7tgvUWOQ5Pyt8ozlMoPLtOZir6MfRuTH9/VYA="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
  };

  # Avoid freezing the system under memory pressure
  services.earlyoom.enable = true;
  services.earlyoom.enableNotifications = true; # Possible DoS vector if untrusted users on same pc.

  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 50;
  };

  nixpkgs.config = {
    allowUnfree = true;
    cudaSupport = hostSettings.cudaSupport;
  };

  # Garbage collection
  nix.gc = {
    automatic = true;
    persistent = false;
    dates = "daily";
    options = "--delete-older-than 7d";
  };
}
