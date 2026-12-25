{ inputs, withSystem, ... }:
{
  imports = [ inputs.pkgs-by-name-for-flake-parts.flakeModule ];

  perSystem =
    { system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfreePackages = [
          "claude"
          "discord"
          "docker-desktop"
          "figma"
          "google-chrome"
          "insta360-link-controller"
          "rex-terminal"
          "sf-symbols"
          "tldraw"
          "ukelele"
        ];
      };

      pkgsDirectory = inputs.self + "/packages";
      pkgsFilterByPlatforms = true;
    };

  flake.overlays.default = _final: prev: {
    local = withSystem prev.stdenv.hostPlatform.system ({ config, ... }: config.packages);
  };

  flake.modules.generic.pkgs-by-name = {
    nixpkgs.overlays = [ inputs.self.overlays.default ];
  };
}
