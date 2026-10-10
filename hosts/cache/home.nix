{
  config,
  inputs,
  pkgs,
  userSettings,
  ...
}:

{
  imports = [
    ../common/home/desktop.nix

    # Programs
    ../../modules/programs/terminals/wezterm/wezterm.nix

    # Desktop
    ../../modules/desktop/compositors/default.nix

  ];

  home = {
    packages = with pkgs; [
      # Quickshell Noctalia configuration
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default

      # Media & Applications
      nautilus # File manager
      kdePackages.ark # Archive manager
      kdePackages.gwenview # Image viewer
      vlc
      obsidian
    ];
  };

  niri = {
    monitors = [ "eDP-1,1920x1080@60,0x0,1" ];
    input.sensitivity = 0.5;
    input.kb_layout = "us";
  };

  # Host-specific home-manager settings
  home.username = userSettings.username;
  home.homeDirectory = userSettings.homeDirectory;
  # Home Manager release defaults for backwards compatibility; only bump when
  # deliberately migrating to a new release's defaults.
  home.stateVersion = "26.05";
}
