{ pkgs, inputs, ... }:

{
  imports = [
    ../common/home/desktop.nix

    # Services
    ../../modules/services/home/easyeffects.nix
    ../../modules/services/home/udiskie.nix
    ../../modules/services/home/openrgb.nix

    # Desktop
    ../../modules/desktop/compositors/default.nix
    ../../modules/desktop/seanime.nix

    # Anime4K + MVUtensils interpolation stack (dedicated-GPU host only)
    ../../modules/programs/anime4k/anime4k.nix
  ];

  home.packages = [
    # nixpkgs' cargo setup hook now forces Cargo builds to link against the
    # system AWS-LC, but pengvin's package doesn't list it as a build input.
    (inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.aws-lc ];
    }))
  ];

  my.hyprland.extraConfig = ''
    -- Monitors (vrr = 2: VRR only for fullscreen apps)
    hl.monitor({
      output = "DP-1",
      mode = "2560x1440@240",
      position = "0x0",
      scale = 1,
      vrr = 2,
    })

    hl.monitor({
      output = "DP-3",
      mode = "2560x1440@120",
      position = "2560x-600",
      scale = 1,
      transform = 3,
      vrr = 2,
    })

    -- Input
    hl.config({
      input = {
        sensitivity = -0.75,
        kb_layout = "us",
        accel_profile = "flat",
      },
    })
  '';
}
