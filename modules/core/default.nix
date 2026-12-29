{ hostSettings, ... }:

{
  imports = [
    ./bluetooth.nix
    ./boot.nix
    ./locale.nix
    ./networking.nix
    ./nix.nix
    ./users.nix
    ./services.nix
    ./secrets.nix
  ];

  # NixOS compatibility defaults; only bump when deliberately migrating
  # defaults between releases.
  system.stateVersion = hostSettings.stateVersion;
}
