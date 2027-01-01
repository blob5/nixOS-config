{ inputs, pkgs, ... }:

let
  blender = pkgs.symlinkJoin {
    name = "blender-wrapped";
    paths = [
      (pkgs.blender.override {
        waylandSupport = true;
      })
    ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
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
    ../../modules/services/nixos/pia.nix
    ../../modules/drivers/amd.nix
    ../../modules/desktop/compositors/system.nix
  ];

  hardware.i2c.enable = true;

  services.flatpak.enable = true;

  hardware.wooting.enable = true;
  services.lact.enable = true; # AMD overclocking tool
  hardware.amdgpu.overdrive.enable = true; # Enable AMD overclocking functionality

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Host-specific system packages
  environment.systemPackages = with pkgs; [
    openrgb-with-all-plugins

    # Ametyst mod manager
    # disabled for now: pulls in pyside6 -> qtwebengine (huge source build)
    # inputs.amethyst-mod-manager.packages.${pkgs.stdenv.hostPlatform.system}.default

    darktable # color grading
    blender
    davinci-resolve
    ungoogled-chromium # for wooting and playwright
    gale
    unsloth-desktop
  ];
}
