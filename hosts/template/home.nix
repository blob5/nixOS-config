{
  config,
  pkgs,
  userSettings,
  ...
}:

{
  imports = [
    # Programs
    # ../../modules/programs/terminals/zsh/zsh.nix
    # ../../modules/programs/git.nix

    # Desktop
    # ../../modules/desktop/fonts.nix
    # ../../modules/desktop/stylix/stylix.nix

    # Packages
    # ../../modules/packages/home/CLI-tools.nix
    # ../../modules/packages/home/home-manager.nix
  ];

  # Host-specific home-manager settings
  home.username = userSettings.username;
  home.homeDirectory = userSettings.homeDirectory;
  # Home Manager release defaults for backwards compatibility; only bump when
  # deliberately migrating to a new release's defaults.
  home.stateVersion = "26.05";
}
