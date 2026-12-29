{
  lib,
  stdenvNoCC,
  fetchurl,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ical-guy";
  version = "0.15.1";

  src = fetchurl {
    url = "https://github.com/itspriddle/ical-guy/releases/download/v${finalAttrs.version}/ical-guy-v${finalAttrs.version}-macos-universal.tar.gz";
    hash = "sha256-zgZSTEXsRtNl3RBsMHZ2Qq3Re0OL3FBiLNx/ARExLFY=";
  };

  __structuredAttrs = true;
  strictDeps = true;
  sourceRoot = ".";

  dontConfigure = true;
  dontBuild = true;
  # Keep the binary signed as shipped
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    install -D --target-directory="$out/bin" -- ical-guy
    install -D --mode=u=rw,go=r --target-directory="$out/share/man/man1" -- man/man1/ical-guy.1

    runHook postInstall
  '';

  meta = {
    description = "Query macOS calendar events from the command line";
    homepage = "https://github.com/itspriddle/ical-guy";
    license = lib.licenses.mit;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainProgram = "ical-guy";
  };
})
