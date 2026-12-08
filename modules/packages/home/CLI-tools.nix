{
  config,
  inputs,
  lib,
  pkgs,
  userSettings,
  ...
}:
{

  home = {
    packages = with pkgs; [

      inputs.pyroclear.packages.${pkgs.stdenv.hostPlatform.system}.default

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
      ttt # terminal IDE (replaced fresh)
      yazi # file manager
      yt-dlp # youtube downloader
      dig # domain name server
      openssl # Cryptographic library
    ];
  };
  # Nix search for CLI
  programs.nh = {
    enable = true;
    flake = "${userSettings.homeDirectory}/.config/nixos";
  };

  # ttt (terminal IDE).
  # Settings are merged into ~/.config/ttt/settings.json at activation so ttt
  # can keep writing the file itself (theme picker, Options toggles);
  # Nix-managed keys always win.
  home.activation.tttSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] (
    lib.hm.generators.mkImpureConfigMerger {
      inherit pkgs;
      format = "json";
      empty = "{}";
      jqOperation = "$dynamic * $static";
      path = "${config.xdg.configHome}/ttt/settings.json";
      staticSettings = (pkgs.formats.json { }).generate "ttt-settings" {
        # `ttt file` opens in a running editor instead of a new one
        reuseWindow = true;

        # File-type icons, rendered via kitty's JetBrainsMono Nerd Font
        appearance.icons = "nerd-font";

        # Use the terminal's background color instead of ttt's theme background
        editor.transparentBackground = true;

        # Format via the language server (nixd) on save
        editor.formatOnSave = true;

        # Explorer follows the active file
        explorer.autoReveal = true;

        # Same Nix LSP as everywhere else
        lsp.servers.nixd = {
          command = [ "nixd" ];
          languages = {
            ".nix" = "nix";
          };
          initializationOptions.formatting.command = [ "nixfmt" ];
        };
      };
    }
  );

  programs.lazygit = {
    enable = true;

    settings = {
      os = {
        edit = "ttt {{filename}}";
        editAtLine = "ttt {{filename}}:{{line}}";
        editAtLineAndWait = "ttt --new-window {{filename}}:{{line}}";
        editInTerminal = true;
        openDirInEditor = "ttt {{dir}}";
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
