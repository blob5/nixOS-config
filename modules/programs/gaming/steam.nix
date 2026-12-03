{
  pkgs,
  userSettings,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    protonup-qt # managing Proton versions
  ];

  programs = {
    gamemode.enable = true; # Add "gamemoderun %command%" to launch options to use gamemode
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
    };
  };

  # Performance overlay; add "mangohud %command%" to launch options.
  # Home Manager installs mangohud for the user and writes MangoHud.conf.
  home-manager.users.${userSettings.username}.programs.mangohud = {
    enable = true;

    settings = {
      # Toggle the HUD with Left Shift + F12 (MangoHud default is Right Shift + F12)
      toggle_hud = "Shift_L+F12";
    };
  };
}
