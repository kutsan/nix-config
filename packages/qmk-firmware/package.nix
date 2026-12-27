{
  lib,
  fetchFromGitHub,
}:
let
  version = "0.35.2";
in
fetchFromGitHub {
  name = "qmk-firmware-${version}";
  owner = "qmk";
  repo = "qmk_firmware";
  tag = version;
  fetchSubmodules = true;
  hash = "sha256-Jj0CkNw0TR6RF/yRt81vi5rtoVYjmfGBL8dWLAFXdxY=";

  meta = {
    description = "QMK firmware source";
    homepage = "https://qmk.fm";
    license = lib.licenses.gpl2Plus;
  };
}
