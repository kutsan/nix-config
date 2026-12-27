{
  lib,
  stdenvNoCC,
  fetchurl,
  undmg,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ledger-wallet";
  version = "4.32.1";

  src = fetchurl {
    url = "https://download.live.ledger.com/ledger-live-desktop-${finalAttrs.version}-mac.dmg";
    hash = "sha256-HNkWBXHboIL10zpU3ZDo12B2PEtqchIEwdhgBz0y7vw=";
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
    description = "Wallet for Ledger hardware devices";
    homepage = "https://shop.ledger.com/pages/ledger-wallet";
    license = lib.licenses.mit;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "Ledger Wallet.app";
  };
})
