{
  fetchFromGitHub,
  vimPlugins,
}:
# FIX: Drop the pin once nixpkgs has a newer release.
# v2.0.0 themes more plugins and changes their colors.
vimPlugins.catppuccin-nvim.overrideAttrs {
  version = "2.0.0-unstable-2026-12-20";
  src = fetchFromGitHub {
    owner = "catppuccin";
    repo = "nvim";
    rev = "0fc09c2756ba025daca0ade5134665cadd78c5c9";
    hash = "sha256-yChzZcvv1ZNVVZmoYSFkmKqI2mf0SCWB8hQmmG4bQFs=";
  };
}
