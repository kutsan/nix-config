{
  lib,
  stdenvNoCC,
  fetchurl,
  _7zz,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "orcaslicer";
  version = "2.5.4";

  src = fetchurl {
    url = "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v${finalAttrs.version}/OrcaSlicer_Mac_universal_V${finalAttrs.version}.dmg";
    hash = "sha256-9m88yYeb28gpqBOn54kMYrFjooYGsXdCqpNCZjDMfGQ=";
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
    description = "G-code generator for 3D printers";
    homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
    license = lib.licenses.agpl3Only;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "OrcaSlicer.app";
  };
})
