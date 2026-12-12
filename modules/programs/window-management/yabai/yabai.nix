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

      configDirectory = pkgs.linkFarm "yabai-config" {
        "yabairc.sh" = ./yabairc.sh;
        config = ./config;
        "scripts/auto-unzoom.sh" = lib.getExe autoUnzoomScript;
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
