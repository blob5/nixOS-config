{ hostSettings, ... }:

let
  role = hostSettings.role;
  isGraphical = role != "server";
in

{
  services = {

    resolved.enable = true;

    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    seatd.enable = isGraphical;

    upower.enable = isGraphical; # for battery status and power management

    pcscd.enable = true; # needed for gpg

    printing.enable = isGraphical;

    power-profiles-daemon.enable = isGraphical;

    udisks2.enable = true;

    gnome.gnome-keyring.enable = true;

    gvfs.enable = isGraphical; # for virtual filesystem support "trash, network shares, etc."

  };

  virtualisation.docker.enable = hostSettings.services.docker.enable;

  # Keep dockerd out of the boot path; docker.socket activates it on demand.
  virtualisation.docker.enableOnBoot = false;
}
