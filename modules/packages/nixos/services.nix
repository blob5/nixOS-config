{
  hostSettings,
  lib,
  pkgs,
  ...
}:
let
  role = hostSettings.role;
  isGraphical = role != "server";
in
{

  environment.systemPackages =
    with pkgs;
    [

      # System Services
      awww
      brightnessctl
      lm_sensors
      iw
      home-manager
      ddcutil # for controlling monitor settings
    ]
    # bluez itself comes from hardware.bluetooth; these need a desktop.
    ++ lib.optionals isGraphical [
      gnome-bluetooth
      bluez-tools
    ];

  services.envfs.enable = true;
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  programs.nix-ld.enable = true;
  programs.gpu-screen-recorder.enable = isGraphical;
  services.input-remapper.enable = isGraphical;
  programs.zsh.enable = true;
  security.polkit.enable = true;

  # gpg-agent (pinentry, SSH support, TTLs) is managed by Home Manager in
  # modules/programs/gpg.nix.
  programs.gnupg.agent.enable = true;
}
