{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

let
  # Google's update service assigns this id per release; the nixpkgs package records the
  # current one.
  releaseId = "khtsgx7k5hrysnek3qemxf6x4a";
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "google-chrome";
  version = "159.0.8154.113";

  src = fetchurl {
    url = "https://dl.google.com/release2/chrome/${releaseId}_${finalAttrs.version}/GoogleChrome-${finalAttrs.version}.dmg";
    hash = "sha256-pLMwJAXPcqKyE6h4UGETu8v2sxeFwTNmIrErl+j2M3w=";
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
    description = "Web browser from Google";
    homepage = "https://www.google.com/chrome";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "Google Chrome.app";
  };
})
