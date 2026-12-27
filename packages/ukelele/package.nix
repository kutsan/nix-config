{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ukelele";
  version = "3.7.2";

  src = fetchurl {
    url = "https://software.sil.org/downloads/r/ukelele/Ukelele_${finalAttrs.version}.dmg";
    hash = "sha256-qo2Gm6avSYvY5PEBgdH4HGIY5f49BU/3TnhbRGXomPQ=";
  };

  __structuredAttrs = true;
  strictDeps = true;
  nativeBuildInputs = [ undmg ];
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
    description = "Unicode keyboard layout editor";
    homepage = "https://software.sil.org/ukelele";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "Ukelele.app";
  };
})
