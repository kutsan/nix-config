{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "obs";
  version = "33.0.3";

  src = fetchurl {
    url = "https://github.com/obsproject/obs-studio/releases/download/${finalAttrs.version}/OBS-Studio-${finalAttrs.version}-macOS-Apple.dmg";
    hash = "sha256-kiEoc7b4TFQoUgPKw/hGWQrADfrXazEs8mYQD/Xt8Mg=";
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
    description = "Live streaming and screen recording software";
    homepage = "https://obsproject.com";
    license = lib.licenses.gpl2Plus;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "aarch64-darwin" ];
    mainDarwinApp = "OBS.app";
  };
})
