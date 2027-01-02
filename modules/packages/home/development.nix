{ pkgs, ... }:
{

  home = {
    packages = with pkgs; [

      # Development
      git

      # Canonical LSPs + formatters: Zed, ttt, and opencode all find these
      # on PATH from here.
      nixd
      nixfmt
      yaml-language-server
      prettier

      python3
    ];
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };
}
