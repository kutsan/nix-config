{
  fetchFromGitHub,
  vimPlugins,
}:
# FIX: Drop the pin once nixpkgs has a newer release.
# v2.0.0 themes more plugins and changes their colors.
vimPlugins.catppuccin-nvim.overrideAttrs {
  version = "2.0.0-unstable-2026-08-09";
  src = fetchFromGitHub {
    owner = "catppuccin";
    repo = "nvim";
    rev = "edefef779ab08ce1a4a404713e3012b0d202bd35";
    hash = "sha256-EVTNyE0tkPAAgp55sHjxEGtY25sSqSs9nmI4liPJxm4=";
  };
}
