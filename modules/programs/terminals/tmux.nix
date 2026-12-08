{ pkgs, ... }:

{
  programs.tmux = {
    mouse = true;
    focusEvents = true;
    aggressiveResize = true;
    clock24 = true;
    historyLimit = 50000;
    enable = true;
    escapeTime = 0;

    # tmux-256color + Tc passthrough so truecolor apps (e.g. ttt) render full
    # color inside tmux
    terminal = "tmux-256color";
    extraConfig = "set -ga terminal-overrides ',*:Tc'";

    plugins = [
      pkgs.tmuxPlugins.sensible
      pkgs.tmuxPlugins.tokyo-night-tmux
    ];
  };
}
