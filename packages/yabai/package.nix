{
  fetchFromGitHub,
  pkgs,
}:
pkgs.yabai.overrideAttrs (
  finalAttrs: _: {
    version = "7.11.0";
    src = fetchFromGitHub {
      owner = "Christian-SC26";
      repo = "yabai";
      tag = "v${finalAttrs.version}";
      hash = "sha256-rDvBnTbHw6L4Get6SiXMhHIgYeOv/8zZs2X8D/vwQxg=";
    };
  }
)
