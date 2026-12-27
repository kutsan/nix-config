{
  lib,
  stdenvNoCC,
  fetchurl,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "skhd-zig";
  version = "0.2.4";

  src = fetchurl {
    url = "https://github.com/jackielii/skhd.zig/releases/download/v${finalAttrs.version}/skhd-arm64-macos.tar.gz";
    hash = "sha256-lL9zNnfSlp0+7c9BYSyhhWgGDj+ToB9T5GoHmja86/0=";
  };

  __structuredAttrs = true;
  strictDeps = true;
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
    description = "Hotkey daemon";
    homepage = "https://github.com/jackielii/skhd.zig";
    license = lib.licenses.mit;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "aarch64-darwin" ];
    mainDarwinApp = "skhd.app";
  };
})
