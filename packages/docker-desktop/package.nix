{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

let
  build = "249122";
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "docker-desktop";
  version = "4.103.0";

  src = fetchurl {
    url = "https://desktop.docker.com/mac/main/arm64/${build}/Docker.dmg";
    hash = "sha256-LiwAKi2cCmcxRRFfPNvgf8KrLpFmviaetBTzWfnQf34=";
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
    description = "Application for building and running containers";
    homepage = "https://www.docker.com/products/docker-desktop";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "aarch64-darwin" ];
    mainDarwinApp = "Docker.app";
  };
})
