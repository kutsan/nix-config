{
  lib,
  stdenvNoCC,
  fetchurl,
  _7zz,
  cpio,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "sf-symbols";
  version = "27.3";

  # Apple replaces this file in place with each release, so the hash only matches until then
  src = fetchurl {
    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Symbols-${lib.versions.major finalAttrs.version}.dmg";
    hash = "sha256-oSZTntoui25JYpcRQ42fRKTtTNhQVEziOuKNdBgU/xM=";
  };

  outputs = [
    "out"
    "fonts"
  ];

  __structuredAttrs = true;
  strictDeps = true;
  nativeBuildInputs = [
    _7zz
    cpio
  ];

  # The disk image holds an installer package, whose payload holds the application and the fonts
  unpackPhase = ''
    runHook preUnpack

    7zz x -bso0 -bsp0 "$src" SFSymbols.pkg
    7zz x -so SFSymbols.pkg SFSymbolsPackage.pkg/Payload \
      | gzip --decompress \
      | cpio --extract --make-directories --quiet

    runHook postUnpack
  '';

  dontConfigure = true;
  dontBuild = true;
  # Keep the application signed as shipped
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    mkdir --parents -- "$out/Applications"
    cp --recursive -- "Applications/${finalAttrs.meta.mainDarwinApp}" "$out/Applications"

    install -D --mode=u=rw,go=r --target-directory="$fonts/share/fonts/opentype" -- Library/Fonts/*.otf
    install -D --mode=u=rw,go=r --target-directory="$fonts/share/fonts/truetype" -- Library/Fonts/*.ttf

    runHook postInstall
  '';

  meta = {
    description = "Library of configurable symbols for Apple platforms, with the San Francisco fonts";
    homepage = "https://developer.apple.com/sf-symbols";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.platforms.darwin;
    mainDarwinApp = "SF Symbols.app";
  };
})
