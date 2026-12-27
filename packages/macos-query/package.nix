{
  lib,
  stdenv,
  swiftPackages,
}:
let
  inherit (stdenv.hostPlatform) darwinArch darwinMinVersion;
in
swiftPackages.stdenv.mkDerivation {
  name = "macos-query";

  src = ./macos-query.swift;
  dontUnpack = true;

  nativeBuildInputs = [ swiftPackages.swift ];

  buildPhase = ''
    runHook preBuild

    swiftc -O -target ${darwinArch}-apple-macosx${darwinMinVersion} \
      -o macos-query "$src"

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -D --target-directory="$out/bin" -- macos-query

    runHook postInstall
  '';

  meta = {
    description = "Print facts about macOS as JSON";
    mainProgram = "macos-query";
    platforms = lib.platforms.darwin;
  };
}
