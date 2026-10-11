# Shared custom mpv built with VapourSynth support. Used both by the
# entertainment package list and the Seanime URL handler so the two stay in
# sync without an implicit `_module.args` dependency.
pkgs:
pkgs.mpv.override {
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
}
