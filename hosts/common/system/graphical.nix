{ ... }:

{
  imports = [
    ./base.nix
    ../../../modules/core/defaultapps.nix
    ../../../modules/services/nixos/audio.nix
    ../../../modules/services/nixos/sddm.nix
    ../../../modules/packages/nixos/desktop.nix
    ../../../modules/packages/nixos/applications.nix
    ../../../modules/desktop/skwd-wall.nix
  ];
}
