{
  pkgs,
  userSettings,
  ...
}:

{
  imports = [
    ../common/home/base.nix

    # system
    ../../modules/desktop/fonts.nix
    
    # Packages
    ../../modules/packages/home/development.nix

  ];

  home = {
    packages = with pkgs; [
      hyperion-ng
    ];
  };

  # Host-specific home-manager settings
  home.username = userSettings.username;
  home.homeDirectory = userSettings.homeDirectory;
  # Home Manager release defaults for backwards compatibility; only bump when
  # deliberately migrating to a new release's defaults.
  home.stateVersion = "26.05";

}
