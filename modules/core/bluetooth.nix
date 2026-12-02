{
  lib,
  hostSettings,
  pkgs,
  ...
}:

{
  # Bluetooth is only enabled on graphical machines; the headless server
  # does not need the stack at all.
  hardware.bluetooth = lib.mkIf (hostSettings.role != "server") {
    enable = true;
    powerOnBoot = true;
    package = pkgs.bluez;
    settings.Policy.AutoEnable = "true";
    settings.General = {
      Enable = "Source,Sink,Media,Socket";
      Name = "Hello";
      ControllerMode = "dual";
      FastConnectable = "true";
      Experimental = "true";
      KernelExperimental = "true";
    };
  };
}
