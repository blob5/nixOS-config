{ inputs, pkgs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.twilight
  ];
  programs.zen-browser.enable = true;

  home = {
    packages = with pkgs; [
      # Quickshell Noctalia configuration
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    
      # skwd-wall wallpaper application
      inputs.skwd-wall.packages.${pkgs.stdenv.hostPlatform.system}.default
              
      # Fluxer chat app
      inputs.fluxer.packages.${pkgs.stdenv.hostPlatform.system}.default
      
      # Ametyst mod manager
      inputs.amethyst-mod-manager.packages.${pkgs.stdenv.hostPlatform.system}.default

      
      # Media & Applications
      nautilus # File manager
      kdePackages.ark # Archive manager
      kdePackages.gwenview # Image viewer
      kdePackages.qttools # Qt development tools required for KDE connect noctalia plugin
      qbittorrent # Torrent client
      vlc # Media player
      foliate # E reader
      superfile # Terminal file manager
      obsidian # Note-taking app
      moonlight-qt # Game streaming client
      heroic # Game launcher
      remmina # Remote desktop client
      element-desktop # Matrix client
      gnome-calculator
      baobab # Disk usage analyzer
      tesseract4 # image to text engine
      signal-desktop # Encrypted messaging app
      solaar # Logitech device manager
      proton-vpn-cli
      spotatui
      feishin # music player
      steamcmd
      hyprpolkitagent # authentication agent
    ];
  };
}
