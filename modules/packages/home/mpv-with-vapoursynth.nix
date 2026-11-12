# Shared custom mpv built with VapourSynth support.
# Used by both the entertainment package list and Seanime.

pkgs:

let
  mpv = pkgs.mpv.override {
    mpv-unwrapped = pkgs.mpv-unwrapped.override {
      vapoursynthSupport = true;
      alsaSupport = true;
      pulseSupport = true;
      pipewireSupport = true;
    };

    scripts = with pkgs.mpvScripts; [
      modernz
      mpris
    ];
  };
in
pkgs.symlinkJoin {
  name = "mpv-with-vapoursynth";
  paths = [ mpv ];

  nativeBuildInputs = [ pkgs.makeWrapper ];

  postBuild = ''
    wrapProgram "$out/bin/mpv" \
      --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [ pkgs.vapoursynth ]}"
  '';
}
