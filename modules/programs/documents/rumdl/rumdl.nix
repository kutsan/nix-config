{
  flake.modules.homeManager.rumdl =
    { config, pkgs, ... }:
    {
      home.packages = [ pkgs.rumdl ];

      xdg.configFile."rumdl/rumdl.toml".source = ./rumdl.toml;

      home.checks = [
        (pkgs.runCommand "check-rumdl-config" { nativeBuildInputs = [ pkgs.rumdl ]; } ''
          mkdir empty
          rumdl check \
            --no-cache \
            --deny-config-warnings \
            --config ${config.xdg.configFile."rumdl/rumdl.toml".source} \
            empty
          touch -- "$out"
        '')
      ];
    };
}
