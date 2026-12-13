{
  flake.modules.darwin.yabai =
    { lib, pkgs, ... }:
    let
      autoUnzoomScript = pkgs.writeShellApplication {
        name = "auto-unzoom";
        runtimeInputs = [
          pkgs.jq
          pkgs.local.yabai
        ];
        text = builtins.readFile ./scripts/auto-unzoom.sh;
      };

      configDirectory = pkgs.stdenvNoCC.mkDerivation {
        name = "yabai-config";
        src = lib.fileset.toSource {
          root = ./.;
          fileset = lib.fileset.unions [
            ./yabairc.sh
            ./config
          ];
        };
        buildInputs = [ pkgs.bashNonInteractive ];
        installPhase = ''
          cp --recursive -- . "$out" &&
            mkdir --parents -- "$out/scripts" &&
            ln --symbolic -- "${lib.getExe autoUnzoomScript}" "$out/scripts/auto-unzoom.sh"
        '';
      };
    in
    {
      services.yabai = {
        enable = true;
        package = pkgs.local.yabai;
        extraConfig = "${configDirectory}/yabairc.sh";
      };

      home-manager.sharedModules = [
        {
          manualSetup.yabai = [ "Create your desktops in Mission Control." ];
        }
      ];
    };
}
