{ inputs, pkgs, ... }:
let
  mpv-unwrapped-with-vapoursynth = pkgs.mpv-unwrapped.override {
    vapoursynthSupport = true;
    alsaSupport        = true;
    pulseSupport       = true;
    pipewireSupport    = true;
  };

  mpv-with-vapoursynth = pkgs.mpv.override {
    mpv-unwrapped = mpv-unwrapped-with-vapoursynth;
    scripts = with pkgs.mpvScripts; [
      modernz
      mpris
    ];
  };

  lobster-wrapped = pkgs.symlinkJoin {
    name = "lobster-with-vapoursynth-mpv";
    paths = [ inputs.lobster.packages."${pkgs.system}".default ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      rm -f $out/bin/lobster
      if [ -e ${inputs.lobster.packages."${pkgs.system}".default}/bin/.lobster-wrapped ]; then
        cp ${inputs.lobster.packages."${pkgs.system}".default}/bin/.lobster-wrapped $out/bin/lobster
      else
        cp ${inputs.lobster.packages."${pkgs.system}".default}/bin/lobster $out/bin/lobster
      fi
      chmod +x $out/bin/lobster
      wrapProgram $out/bin/lobster \
        --prefix PATH : "${mpv-with-vapoursynth}/bin"
    '';
  };
in
{
  # EXPORT THE CUSTOM MPV TO OTHER MODULES
  _module.args.customMpv = mpv-with-vapoursynth;

  home.packages = with pkgs; [
    mpv-with-vapoursynth
    lobster-wrapped
    ffmpeg
    vapoursynth
    vapoursynth-mvtools
    vapoursynth-bestsource
    chafa
    ani-skip
    ani-cli
  ];
}
