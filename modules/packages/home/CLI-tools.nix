{ inputs, pkgs, userSettings, ... }:
{

  home = {
    packages = with pkgs; [
      
      inputs.pyroclear.packages.${pkgs.stdenv.hostPlatform.system}.default
      
      # TUI for nixpkgs
      inputs.lazyflakes.packages.${pkgs.stdenv.hostPlatform.system}.default

      # CLI tools
      btop
      aria2
      ookla-speedtest
      zoxide
      fzf
      eza
      tree
      jq
      ncdu
      entr
      superfile
      fastfetch
      spotdl
      duf # Disk usage utility
      lazydocker
      ripgrep # better grep
      fd # better find
      bat
      bat-extras.core
      glib
      gh
      nixpkgs-track
      lavat # lavalamp ascii
      rainfrog # TUI database tool
      yazi # file manager
      yt-dlp # youtube downloader
      dig # domain name server
    ];
  };
  # Nix search for CLI
  programs.nh = {
    enable = true;
    flake = "${userSettings.homeDirectory}/.config/nixos";
  };
  
  programs.fresh-editor = {
      enable = true;
      defaultEditor = true;
      settings = {
          theme = "terminal";
          screensaver = true;
          editor = {
              line_wrap = false;
              mouse_support = true;
          };
          lsp = {
              nix = {
                  command = "nixd";
                  auto_start = true;
              };
          };
      };
  };
  
    programs.lazygit = {
      enable = true;
    
      settings = {
        os = {
          edit = "fresh {{filename}}";
          editAtLine = "fresh {{filename}}:{{line}}";
          editAtLineAndWait = "fresh --cmd daemon open-file . {{filename}}:{{line}} --wait";
          editInTerminal = true;
          openDirInEditor = "fresh {{dir}}";
        };
      };
    };

  programs.micro = {
    enable = true;
    settings = {
      clipboard = "terminal";
    };
  };
}
