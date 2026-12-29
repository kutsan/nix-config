{ inputs, ... }:
{
  flake.modules.darwin.sketchybar = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.sketchybar ];
  };

  flake.modules.homeManager.sketchybar =
    {
      config,
      lib,
      osConfig,
      pkgs,
      ...
    }:
    {
      programs.sketchybar = {
        enable = true;
        package = pkgs.local.sketchybar;
        configType = "lua";
        sbarLuaPackage = pkgs.local.sbarlua;
        config = {
          source = pkgs.symlinkJoin {
            name = "sketchybar-config";
            paths = [
              ./config
              (pkgs.writeTextDir "nix/values.lua" "return ${
                lib.generators.toLua { } {
                  font_family = builtins.head config.fonts.fontconfig.defaultFonts.monospace;
                }
              }\n")
            ];
          };
          recursive = true;
        };
        extraPackages = [
          osConfig.services.yabai.package
          pkgs.local.ical-guy
        ];
      };

      xdg.configFile.sketchybar.onChange = ''
        ${lib.getExe config.programs.sketchybar.package} --reload
      '';
    };
}
