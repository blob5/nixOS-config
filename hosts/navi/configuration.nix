{ pkgs, ... }:

let
  blender = pkgs.symlinkJoin {
    name = "blender-wrapped";
    paths = [
      (pkgs.blender.override {
        waylandSupport = true;
      })
    ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/blender \
        --set LD_PRELOAD "${pkgs.rocmPackages.rocm-comgr}/lib/libamd_comgr.so.3"
    '';
  };
in
{

  imports = [
    ./hardware-configuration.nix

    ../common/system/graphical.nix

    # Programs/services/modules
    ../../modules/virtualization/virtualization.nix
    ../../modules/programs/gaming/steam.nix
    ../../modules/programs/gaming/minecraft.nix
    ../../modules/programs/wine.nix
    ../../modules/services/nixos/sunshine.nix
    ../../modules/services/nixos/openrgb.nix
    ../../modules/drivers/amd.nix
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.hardware.openrgb.motherboard = "amd";
  services.hardware.openrgb.startupProfile = "/home/blob/.config/OpenRGB/gaming.orp";
  hardware.i2c.enable = true;

  services.flatpak.enable = true;

  networking = {
    interfaces = {
      enp42s0 = {
        wakeOnLan.enable = true;
      };
    };
    firewall = {
      allowedUDPPorts = [ 9 ]; # required for wake on lan
    };
  };

  hardware.wooting.enable = true;
  services.lact.enable = true; # AMD overclocking tool
  hardware.amdgpu.overdrive.enable = true; # Enable AMD overclocking functionality

  boot.kernelPackages = pkgs.linuxPackages_latest;
  hardware.firmware = [ pkgs.linux-firmware ];

  nixpkgs.config.rocmSupport = true;

  # Host-specific system packages
  environment.systemPackages = with pkgs; [
    # Drawing
    opentabletdriver
    openrgb-with-all-plugins
    krita

    darktable # color grading
    pwntools
    gdb
    blender
    davinci-resolve
    ungoogled-chromium # for wooting
    gale
    ollama
  ];

  # Original install version,
  # This is only used by some packages for backwards compatibility.
  # use channels if you want to update package versions.
  # DO NOT UPDATE THIS UNLESS YOU KNOW WHAT YOU ARE DOING
  system.stateVersion = "24.11";
}
