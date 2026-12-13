{
  flake.modules.darwin.sketchybar =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      configDirectory = pkgs.stdenvNoCC.mkDerivation {
        name = "sketchybar-config";
        src = lib.fileset.toSource {
          root = ./.;
          fileset = lib.fileset.difference ./. ./sketchybar.nix;
        };
        buildInputs = [ pkgs.bashNonInteractive ];
        installPhase = ''cp --recursive -- . "$out"'';
      };
    in
    {
      services.sketchybar = {
        enable = true;
        config = "${configDirectory}/sketchybarrc.sh";
        extraPackages = [
          config.services.yabai.package
          pkgs.local.macos-next-calendar-event
        ];
      };

      launchd.user.agents.sketchybar.environment.MONOSPACE_FONT_FAMILY =
        builtins.head
          config.home-manager.users.${config.systemConstants.primaryUser.username}.fonts.fontconfig.defaultFonts.monospace;
    };
}
