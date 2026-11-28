{
  lib,
  stdenv,
  swiftPackages,
}:
let
  inherit (stdenv.hostPlatform) darwinArch darwinMinVersion;
in
swiftPackages.stdenv.mkDerivation {
  name = "macos-airdrop-url";

  src = ./airdrop-url.swift;
  dontUnpack = true;

  nativeBuildInputs = [ swiftPackages.swift ];

  buildPhase = ''
    runHook preBuild

    swiftc -O -target ${darwinArch}-apple-macosx${darwinMinVersion} \
      -o airdrop-url "$src"

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -D --target-directory="$out/bin" -- airdrop-url

    runHook postInstall
  '';

  meta = {
    description = "Share a URL with AirDrop";
    mainProgram = "airdrop-url";
    platforms = lib.platforms.darwin;
  };
}
