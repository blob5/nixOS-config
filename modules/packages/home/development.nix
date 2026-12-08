{ pkgs, ... }:
{

  home = {
    packages = with pkgs; [

      # Development
      git

      # Canonical Nix LSP + formatter: Zed, ttt, and opencode all find these
      # on PATH from here.
      nixd
      nixfmt

      python3
    ];
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };
}
