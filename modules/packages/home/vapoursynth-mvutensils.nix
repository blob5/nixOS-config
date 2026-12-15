# VapourSynth MVUtensils plugin: faster/cleaner MVTools refactor.
# Used by the Navi mpv stack (modules/programs/anime4k); MVTools is no
# longer shipped.
#
# Upstream: https://github.com/myrsloik/mvutensils
# Pinned revision: 858d6c9 (post-v10 fixes; the revision measured on Navi).
#
# Notes:
#   - VapourSynth R73's Python module lacks get_include(), so meson.build is
#     patched to take the include directory from pkg-config instead. The
#     install location is moved from the Python site-packages to
#     lib/vapoursynth, matching the other plugin packages here.
#   - Upstream builds three x86-64 ISA variants (baseline, AVX2, znver4)
#     sharing the same plugin id. They are installed side by side under
#     their upstream names; the Home Manager module links the AVX2 variant
#     for Navi's Zen 3 CPU (no AVX-512).
#   - Depends only on single-precision FFTW (fftwFloat); no GPU, CUDA, or
#     NVIDIA dependency.

pkgs:

let
  inherit (pkgs) lib stdenv;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "vapoursynth-mvutensils";
  version = "10-unstable-2026-11-17";

  src = pkgs.fetchFromGitHub {
    owner = "myrsloik";
    repo = "mvutensils";
    rev = "858d6c9909fc5f6c1c53ffb7189e7ffaf177032a";
    hash = "sha256-G2Go5OD22MjtHoS1x4+6a6io8CEc7TMYuD8VU7I/vZ0=";
  };

  nativeBuildInputs = [
    pkgs.meson
    pkgs.ninja
    pkgs.pkg-config
  ];

  buildInputs = [
    pkgs.vapoursynth
    pkgs.fftwFloat
  ];

  # LTO drops symbols from the per-ISA static kernel libraries with Nix's
  # GCC/binutils toolchain (plugin fails to load with undefined FlowFetch
  # symbols). Upstream builds fine without it.
  mesonFlags = [ "-Db_lto=false" ];

  postPatch = ''
    # VapourSynth R73 has no vapoursynth.get_include(); use the pkg-config
    # include directory (which points directly at .../include/vapoursynth).
    substituteInPlace meson.build --replace-fail \
      "py = import('python').find_installation(pure: false)" \
      "# python discovery not used (patched for pkgs.vapoursynth)"
    substituteInPlace meson.build --replace-fail \
      "    run_command(py, '-c', 'import vapoursynth as vs; print(vs.get_include())', check: true).stdout().strip()," \
      "    dependency('vapoursynth').get_variable(pkgconfig: 'includedir'),"
    # Install as a regular VapourSynth plugin directory, not in Python's
    # site-packages, so home-manager can link the variants directly.
    substituteInPlace meson.build --replace-fail \
      "install_dir = py.get_install_dir() / 'vapoursynth/plugins/mvutensils'" \
      "install_dir = get_option('libdir') / 'vapoursynth'"
  '';

  passthru = {
    pluginPath = "${finalAttrs.finalPackage}/lib/vapoursynth/mvutensils.avx2.so";
    baselinePluginPath = "${finalAttrs.finalPackage}/lib/vapoursynth/mvutensils.so";
    znver4PluginPath = "${finalAttrs.finalPackage}/lib/vapoursynth/mvutensils.zn4.so";
  };

  meta = {
    description = "Faster, cleaned-up MVTools-compatible motion estimation and interpolation plugin for VapourSynth";
    homepage = "https://github.com/myrsloik/mvutensils";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
  };
})
