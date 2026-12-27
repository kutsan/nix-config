{
  lib,
  stdenvNoCC,
  fetchurl,
  _7zz,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "neodisk";
  version = "2.91.0";

  src = fetchurl {
    url = "https://github.com/tkslucas/Neodisk/releases/download/v${finalAttrs.version}/Neodisk-${finalAttrs.version}.dmg";
    hash = "sha256-bFu3tWIJlCA9i30GgBEO8MYZN8YsOw5C2iiAj3gXZ7Y=";
  };

  __structuredAttrs = true;
  strictDeps = true;
  # The disk image holds an APFS volume, which undmg cannot read
  nativeBuildInputs = [ _7zz ];
  sourceRoot = finalAttrs.meta.mainDarwinApp;

  dontConfigure = true;
  dontBuild = true;
  # Keep the application signed as shipped
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    mkdir --parents -- "$out/Applications"
    cp --recursive -- . "$out/Applications/${finalAttrs.meta.mainDarwinApp}"

    runHook postInstall
  '';

  meta = {
    description = "Read-only disk space visualizer";
    homepage = "https://neodisk.app";
    license = lib.licenses.gpl3Only;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "Neodisk.app";
  };
})
