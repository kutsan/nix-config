{ inputs, ... }:
{
  flake.modules.darwin.skhd = {
    homebrew.casks = [
      "jackielii/tap/skhd-zig"
    ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.skhd ];
  };

  flake.modules.homeManager.skhd =
    { osConfig, pkgs, ... }:
    {
      manualSetup.skhd = [ "Run `skhd --start-service`." ];

      xdg.configFile.skhd = {
        source = pkgs.linkFarm "skhd-config" {
          skhdrc = ./skhdrc;
          config = ./config;
        };
        onChange = ''
          if /usr/bin/pgrep -qx skhd; then
            PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH" ${osConfig.homebrew.prefix}/bin/skhd --restart-service
          fi
        '';
      };
    };
}
