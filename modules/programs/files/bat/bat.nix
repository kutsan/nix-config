{ inputs, ... }:
let
  poisonbloom = inputs.poisonbloom.lib.themes.bat;
in
{
  flake.modules.homeManager.bat =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.bat = {
        enable = true;

        config = {
          theme-light = poisonbloom.flavors.light;
          theme-dark = poisonbloom.flavors.dark;
        };

        themes = lib.genAttrs (lib.attrValues poisonbloom.flavors) (name: {
          src = poisonbloom.path;
          file = "${name}.tmTheme";
        });
      };

      home.checks = [
        (pkgs.runCommand "check-bat-config"
          {
            nativeBuildInputs = [
              config.programs.bat.package
              pkgs.writableTmpDirAsHomeHook
            ];
          }
          ''
            printf '%s\n' x | BAT_CONFIG_PATH=${config.xdg.configFile."bat/config".source} bat > /dev/null
            touch -- "$out"
          ''
        )
      ];
    };
}
