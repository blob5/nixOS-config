{ pkgs, ... }:
{

  home = {
    packages = with pkgs; [

      # Development
      git
      nixfmt # nix formatter
      nixd
      
      python312
    ];
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };
}
