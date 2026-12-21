{ pkgs }:
let
  nushell = pkgs.nushell.override {
    additionalFeatures = features: features ++ [ "system-clipboard" ];
  };
in
nushell.overrideAttrs (previousAttrs: {
  version = "0.118.0";
  src = previousAttrs.src.override { hash = "sha256-DdOtEMsPtjeKjaywPPIncMerh2obOda1AKGTJFK92Kc="; };
  cargoHash = "sha256-1qEJoOjA+OjSn6dMWnyIjbCkl91citQjCDz7XL4jvfY=";
  patches = [
    # Nushell hides the hint closure's suggestion inside auto-inserted pairs.
    # https://github.com/nushell/nushell/issues/20036
    ./patches/auto-pair-hinter.patch
    # Nushell waits for the hint closure on every keystroke.
    # https://github.com/nushell/nushell/issues/20035
    ./patches/async-hinter.patch
  ];
  # The line editor polls while a hint can arrive, and on Linux its timeouts under a
  # millisecond truncate to zero and spin. `patches` does not reach vendored crates.
  postPatch = ''
    patch -p1 -d "$cargoDepsCopy"/*/filedescriptor-* < ${./patches/filedescriptor-poll-timeout.patch}
  '';
  # nixpkgs skips the tests that fail in its sandbox by name, for its own version.
  doCheck = false;
})
