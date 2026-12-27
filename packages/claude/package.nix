{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

let
  revision = "36341367c8cb1f07dc05a61b28902830e86018f4";
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "claude";
  version = "20.3155.1";

  src = fetchurl {
    url = "https://downloads.claude.ai/releases/darwin/universal/${finalAttrs.version}/Claude-${revision}.zip";
    hash = "sha256-C5ts0FxQDVbFuyrEii/b0+EyBtfoV36z1JzvLacXvqQ=";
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
    description = "Desktop app for Claude";
    homepage = "https://claude.com/download";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "Claude.app";
  };
})
