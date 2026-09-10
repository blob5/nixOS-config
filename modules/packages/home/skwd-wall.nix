## credits to https://github.com/HomieDerPrakti
{ 
  pkg-config, 
  rustPlatform, 
  lib, 
  fetchgit, 
  bash, 
  python3, 
  makeWrapper, 
  inputs, 
  coreutils, 
  clang, 
  cmake, 
  git, 
  shaderc, 
  ffmpeg, 
  libxkbcommon, 
  wayland, 
  vulkan-headers, 
  alsa-lib, 
  dav1d, 
  libyuv, 
  libGL, 
  vulkan-loader
}:
let
  cargoWall = builtins.fromTOML (builtins.readFile "${inputs.skwd-wall-src}/Cargo.toml");
  cargoDeck = builtins.fromTOML (builtins.readFile "${inputs.skwd-deck-src}/Cargo.toml");
  cargoLens = builtins.fromTOML (builtins.readFile "${inputs.skwd-lens-src}/Cargo.toml");
  cargoPaper = builtins.fromTOML (builtins.readFile "${inputs.skwd-paper-src}/Cargo.toml");
  skwd-deck = rustPlatform.buildRustPackage {
    pname = "skwd-deck-v2";
    version = cargoDeck.workspace.package.version;
    src = inputs.skwd-deck-src;
    cargoLock.lockFile = "${inputs.skwd-deck-src}/Cargo.lock";
    postUnpack = ''
      cp -r --no-preserve=mode,ownership ${inputs.skwd-paper-src} $NIX_BUILD_TOP/skwd-paper
      cp -r --no-preserve=mode,ownership ${inputs.skwd-lens-src} $NIX_BUILD_TOP/skwd-lens
    '';
    postPatch = ''
      substituteInPlace crates/skwd-walld/src/infrastructure/processes/tests.rs \
        --replace-fail 'std::path::Path::new("/bin/true"),
        std::process::Command::new("/bin/true"),' \
	'std::path::Path::new("${coreutils}/bin/true"),
        std::process::Command::new("${coreutils}/bin/true"),'
      while IFS= read -r -d ""; do
        substituteInPlace "$REPLY" --replace-quiet '#!/bin/sh' '#!${bash}/bin/sh'
      done < <(find . -name '*.rs' -print0)
      grep -n 'bin/sh' $(find . -name '*.rs')
    '';

    nativeCheckInputs = [ coreutils ];

    nativeBuildInputs = [
      pkg-config 
      clang
      cmake
      rustPlatform.bindgenHook
      git
      python3
      shaderc
    ];
    buildInputs = [
      ffmpeg
      libxkbcommon
      wayland
      shaderc
    ];
  };

  skwd-lens = rustPlatform.buildRustPackage {
    pname = "skwd-lens";
    version = cargoLens.workspace.package.version;
    src = inputs.skwd-lens-src;
    cargoLock.lockFile = "${inputs.skwd-lens-src}/Cargo.lock";
    nativeBuildInputs = [ pkg-config ];
    buildInputs = [
      libxkbcommon
      wayland
    ];

  };

  skwd-paper-v2 = rustPlatform.buildRustPackage {
    pname = "skwd-paper-v2";
    version = cargoPaper.workspace.package.version;
    src = inputs.skwd-paper-src;
    cargoLock.lockFile = "${inputs.skwd-paper-src}/Cargo.lock";
    VULKAN_INCLUDE_DIR = "${vulkan-headers}/include";

    postPatch = ''
      substituteInPlace crates/paper-cli/src/server_tests.rs \
        --replace-fail '#!/usr/bin/python3' '#!${python3}/bin/python3'
      while IFS= read -r -d ""; do
        substituteInPlace "$REPLY" --replace-quiet '#!/bin/sh' '#!${bash}/bin/sh'
      done < <(find . -name '*.rs' -print0)
    '';

    nativeCheckInputs = [ python3 bash ];

    nativeBuildInputs = [ 
      pkg-config
      cmake
      clang
      rustPlatform.bindgenHook
      git
      shaderc
    ];

    buildInputs = [
      libxkbcommon
      wayland
      shaderc
      alsa-lib
      ffmpeg
      dav1d
      libyuv
    ];

  };
in
rustPlatform.buildRustPackage rec {
  pname = cargoWall.package.name;
  version = cargoWall.workspace.package.version;

  src = inputs.skwd-wall-src;
  
  doCheck = false;

  postUnpack = ''
    cp -r --no-preserve=mode,ownership ${inputs.skwd-deck-src} $NIX_BUILD_TOP/skwd-deck
    cp -r --no-preserve=mode,ownership ${inputs.skwd-lens-src} $NIX_BUILD_TOP/skwd-lens
  '';

  postFixup = ''
    patchelf --add-rpath "${lib.makeLibraryPath [ wayland libGL vulkan-loader libxkbcommon ]}" $out/bin/skwd-wall
    wrapProgram $out/bin/skwd-wall \
      --prefix PATH : "${lib.makeBinPath [ skwd-deck skwd-lens skwd-paper-v2 ]}"
  '';

  postPatch = ''
    while IFS= read -r -d ""; do
      substituteInPlace "$REPLY" --replace-quiet '#!/bin/sh' '#!${bash}/bin/sh'
    done < <(find . -name '*.rs' -print0)
  '';  


  cargoLock = {
    lockFile = "${inputs.skwd-wall-src}/Cargo.lock";
    outputHashes = {
      "iced_layershell-0.19.1" = "sha256-KyJGgLMtMuo51u/rBlQYeBij1fDaIvhGoiNQ2GO9HJI=";
      "iced_wgpu-0.14.0" = "sha256-SHgpOzwEus8oVfJqUW4VZH5vad2N1BlxJ8uh8TkvUNk=";
    };
  };

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];
  buildInputs = [
    libxkbcommon
    wayland
  ];

  passthru = {
    inherit skwd-deck skwd-lens skwd-paper-v2;
  };
}

