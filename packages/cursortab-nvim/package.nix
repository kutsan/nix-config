{
  lib,
  buildGoModule,
  fetchFromGitHub,
  vimUtils,
}:
let
  version = "0.8.1-unstable-2026-12-08";

  # FIX: Move to the next tag once there is one.
  # Pinned to a commit after v0.8.1 for `partial_accept()` in the Lua API and one server per Neovim.
  src = fetchFromGitHub {
    owner = "cursortab";
    repo = "cursortab.nvim";
    rev = "1724c382682415e80e9188b2b1cd2cc4d3f66f57";
    hash = "sha256-mXn3PfMA5Z8iSlUJzeypm9Ps5aCtb7GbXAmuWohi26I=";
  };

  server = buildGoModule {
    pname = "cursortab-server";
    inherit version src;

    modRoot = "server";
    vendorHash = "sha256-4S14Vm2Ju084uxB2Zlku4z5AmIZkNZkQpiNgYrcqIbg=";
    subPackages = [ "." ];
  };
in
vimUtils.buildVimPlugin {
  pname = "cursortab-nvim";
  inherit version src;

  # The plugin starts the server from `server/cursortab` in its own folder, so only the binary is
  # kept there, in place of the Go sources.
  postInstall = ''
    rm --recursive -- "$out/server"
    install -D -- ${lib.getExe' server "cursortab"} "$out/server/cursortab"
  '';

  meta = {
    description = "Edit completions and cursor predictions for Neovim, from local models or hosted providers";
    homepage = "https://github.com/cursortab/cursortab.nvim";
    license = lib.licenses.mit;
  };
}
