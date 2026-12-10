# modules/services/nixos/pia.nix
{ inputs, ... }:

{
  imports = [ inputs.pia.nixosModules.default ];

  services.pia = {
    enable = true;
    protocol = "wireguard";
    # Path only: the actual credentials live in a root-owned file at
    # /etc/pia/credentials, outside the Nix store and this public repo.
    # Format: line 1 = PIA username, line 2 = PIA password.
    credentials.credentialsFile = "/etc/pia/credentials";
    # autoConnect is intentionally left off; the VPN is on-demand only:
    #   pia connect [region]   (no region -> interactive fzf picker)
    #   pia disconnect
    #   pia status --short     (waybar-friendly)
  };

  # Let the pia CLI find the credentials file from any shell. The CLI
  # re-execs itself through sudo with this variable explicitly preserved.
  environment.sessionVariables.PIA_CREDENTIALS_FILE = "/etc/pia/credentials";
}
