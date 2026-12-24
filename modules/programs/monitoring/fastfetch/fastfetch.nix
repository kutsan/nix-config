{
  flake.modules.homeManager.fastfetch =
    { config, pkgs, ... }:
    {
      programs.fastfetch = {
        enable = true;

        settings = {
          logo = {
            type = "small";
            padding = {
              top = 1;
              left = 2;
            };
          };

          display = {
            separator = "  ";
            # The column where values start, one past the longest key and the separator.
            key.width = 9;
          };

          modules = [
            "break"
            {
              type = "os";
              key = "os";
            }
            {
              type = "kernel";
              key = "kernel";
            }
            {
              type = "packages";
              key = "pkgs";
            }
            {
              type = "shell";
              key = "shell";
            }
            {
              type = "editor";
              key = "editor";
            }
            {
              type = "terminal";
              key = "term";
            }
            {
              type = "terminalfont";
              key = "font";
            }
            {
              type = "wm";
              key = "wm";
            }
          ];
        };
      };

      home.checks = [
        (pkgs.runCommand "check-fastfetch-config" { nativeBuildInputs = [ pkgs.jsonschema-cli ]; } ''
          jsonschema-cli validate \
            ${pkgs.fastfetch-unwrapped.src}/doc/json_schema.json \
            --instance ${config.xdg.configFile."fastfetch/config.jsonc".source}
          touch -- "$out"
        '')
      ];
    };
}
