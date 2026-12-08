{ pkgs, ... }:
{
  programs.zed-editor = {
    enable = true;
    package = pkgs.zed-editor;
    defaultEditor = true;

    # Auto-installed by Zed on startup.
    extensions = [
      "github-theme" # GitHub Dark / GitHub Light
      "nix"
    ];

    # LSP and formatter binaries on Zed's PATH.
    extraPackages = with pkgs; [
      nixd
      nixfmt
    ];

    userSettings = {
      base_keymap = "VSCode";

      theme = {
        mode = "dark";
        dark = "GitHub Dark";
        light = "GitHub Light";
      };

      window_decorations = "client";
      cursor_animation.enabled = true;
      buffer_font_family = "JetBrainsMono Nerd Font";

      lsp.nixd.initialization_options.formatting.command = [ "nixfmt" ];
      languages.Nix.language_servers = [
        "nixd"
        "!nil" # nixd only
      ];

      autosave = "on_window_change";
      format_on_save = "on";

      git.auto_fetch = {
        enabled = true;
        interval_secs = 60;
      };
    };
  };
}
