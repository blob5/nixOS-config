{ hostSettings, pkgs, ... }:
let
  role = hostSettings.role or "desktop";
  isGraphical = role != "server";
in
{

  environment.systemPackages = with pkgs; [

    # System Services
    gnome-bluetooth
    awww
    brightnessctl
    bluez
    bluez-tools
    lm_sensors
    iw
    home-manager
    ddcutil # for controlling monitor settings
  ];

  services.envfs.enable = true;
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  programs.nix-ld.enable = true;
  programs.gpu-screen-recorder.enable = isGraphical;
  services.input-remapper.enable = isGraphical;
  programs.zsh.enable = true;
  security.polkit.enable = true;
  
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
