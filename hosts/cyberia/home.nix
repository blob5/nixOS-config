{ ... }:

{
  imports = [
    ../common/home/desktop.nix

    # Services
    ../../modules/services/home/udiskie.nix

    # Desktop
    ../../modules/desktop/compositors/default.nix

  ];

  my.niri = {
    monitors = [ "eDP-1,1920x1080@60,0x0,1" ];

    input.sensitivity = 0.5;
    input.kb_layout = "us";
  };
}
