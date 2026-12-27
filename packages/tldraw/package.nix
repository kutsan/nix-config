{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "tldraw";
  version = "1.28.0";

  src = fetchurl {
    url = "https://github.com/tldraw/tldraw-office/releases/download/v${finalAttrs.version}/tldraw-office-mac-universal.dmg";
    hash = "sha256-PRoNNK5bLouU0IN3KEzKpzgg3xQQnmf9TZicW805L8o=";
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
    description = "Editor for .tldr files";
    homepage = "https://github.com/tldraw/tldraw-office";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "tldraw office.app";
  };
})
