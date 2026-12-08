{
  hostSettings,
  lib,
  pkgs,
  ...
}:

{
  programs.gpg.enable = true;

  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;

    # Qt pinentry on desktops; curses over SSH on the headless server.
    pinentry.package = if hostSettings.role == "server" then pkgs.pinentry-curses else pkgs.pinentry-qt;

    defaultCacheTtl = 3600;
    defaultCacheTtlSsh = 3600;
  };
}
