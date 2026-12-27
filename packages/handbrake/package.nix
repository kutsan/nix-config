{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "handbrake";
  version = "1.12.0";

  src = fetchurl {
    url = "https://github.com/HandBrake/HandBrake/releases/download/${finalAttrs.version}/HandBrake-${finalAttrs.version}.dmg";
    hash = "sha256-jT3la5pyFGuxgE5Tr1apeBZQn5j0eKUg6OoVSZ7TEwk=";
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
    description = "Video transcoder";
    homepage = "https://handbrake.fr";
    license = lib.licenses.gpl2Only;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "HandBrake.app";
  };
})
