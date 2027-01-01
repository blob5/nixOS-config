{ inputs, pkgs, ... }:

{
  imports = [
    inputs.skwd-wall.nixosModules.default
  ];

  services.skwd-deck = {
    enable = true;
    drawingModelPackage =
      inputs.skwd-wall.packages.${pkgs.stdenv.hostPlatform.system}.skwd-drawing-model;
  };
}
