{ hostSettings, ... }:

{
  networking.hostName = hostSettings.hostname;
  networking.networkmanager.enable = true;
  networking.wireguard.enable = true;
  networking.firewall.enable = true;
  networking.nftables.enable = true;

  # Speeds up boot by not waiting for the network on desktops and laptops.
  # Servers keep the wait so remote services and mounts can depend on it.
  systemd.services.NetworkManager-wait-online.enable = hostSettings.role == "server";

  services.netbird = {
    enable = true;
  };
}
