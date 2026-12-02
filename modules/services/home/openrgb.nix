# OpenRGB user service applying a saved profile at session start.
{ pkgs, ... }:

{
  systemd.user.services.openrgb = {
    Unit = {
      Description = "OpenRGB with profile";
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.openrgb-with-all-plugins}/bin/openrgb --profile gaming --startminimized";
      Restart = "on-failure";
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
