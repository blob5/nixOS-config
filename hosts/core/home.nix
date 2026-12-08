{ ... }:

{
  imports = [
    ../common/home/base.nix

    # system
    ../../modules/desktop/fonts.nix

    # Packages
    ../../modules/packages/home/development.nix

  ];
}
