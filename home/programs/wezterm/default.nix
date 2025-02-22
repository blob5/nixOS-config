# home/programs/wezterm/default.nix
{ config, lib, pkgs, ... }: {
  
  programs.wezterm = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    extraConfig = ''

-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

-- For example, changing the color scheme:
config.color_scheme = 'Catppuccin Frappé (Gogh)'

-- and finally, return the configuration to wezterm
return config

'';

  };
}
