{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    # General appearance and behavior
    settings = {
      sync_to_monitor = "yes";

      cursor_shape = "beam";
      cursor_trail = 1;

      enable_audio_bell = "no";
      hide_window_decorations = "yes";

      paste_actions = "no-op";
      remember_window_size = "no";
    };
  };
}
