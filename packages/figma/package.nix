{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "figma";
  version = "126.13.7";

  src = fetchurl {
    url = "https://desktop.figma.com/mac-arm/Figma-${finalAttrs.version}.zip";
    hash = "sha256-GnnVup7oG0pcC+bA35kIBPa3OpPjOLnrMF1Vs1f7T0Q=";
  };

  __structuredAttrs = true;
  strictDeps = true;
  nativeBuildInputs = [ unzip ];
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
    description = "Collaborative interface design tool";
    homepage = "https://www.figma.com";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "aarch64-darwin" ];
    mainDarwinApp = "Figma.app";
  };
})
