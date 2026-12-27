{
  lib,
  stdenvNoCC,
  fetchurl,
  _7zz,
  cpio,
}:

let
  build = "build25";
  assetId = "5691fa4c032d4c15bbaa33dee8188008";
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "insta360-link-controller";
  version = "2.2.5";

  src = fetchurl {
    # A store path cannot hold the parentheses of the file name
    name = "Insta360LinkController-${finalAttrs.version}.pkg";
    url = "https://wassets.insta360.com/common/${assetId}/Insta360LinkController_${finalAttrs.version}(${build}).pkg";
    hash = "sha256-XosousGwOBhco9qAtTdxydgdYvl6iuBzKANYATEp/GI=";
  };

  __structuredAttrs = true;
  strictDeps = true;
  nativeBuildInputs = [
    _7zz
    cpio
  ];

  # The download is an installer package, whose payload holds the application
  unpackPhase = ''
    runHook preUnpack

    7zz x -so "$src" Insta360_Link_Controller.pkg/Payload \
      | gzip --decompress \
      | cpio --extract --make-directories --quiet

    runHook postUnpack
  '';
  sourceRoot = "Applications/${finalAttrs.meta.mainDarwinApp}";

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
    description = "Controller for Insta360 webcams";
    homepage = "https://www.insta360.com";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "Insta360 Link Controller.app";
  };
})
