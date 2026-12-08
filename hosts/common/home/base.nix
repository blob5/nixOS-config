{ hostSettings, ... }:

{
  imports = [
    ../../../modules/programs/opencode.nix
    ../../../modules/programs/terminals/zsh/zsh.nix
    ../../../modules/programs/terminals/tmux.nix
    ../../../modules/programs/git.nix
    ../../../modules/programs/gpg.nix
    ../../../modules/programs/ssh.nix
    ../../../modules/packages/home/archive-tools.nix
    ../../../modules/packages/home/CLI-tools.nix
    ../../../modules/packages/home/home-manager.nix
  ];

  # Home Manager compatibility defaults; only bump when deliberately
  # migrating defaults between releases.
  home.stateVersion = hostSettings.stateVersion;
}
