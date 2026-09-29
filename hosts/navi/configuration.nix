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
    ../../modules/desktop/compositors/system.nix
  ];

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

  # The NixOS release this host was installed with. Controls a handful of
  # backwards-compatibility defaults; only change it when deliberately
  # migrating defaults between releases.
  system.stateVersion = "26.05";
}
