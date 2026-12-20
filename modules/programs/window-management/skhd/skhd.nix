{ inputs, ... }:
{
  flake.modules.darwin.skhd = {
    homebrew.casks = [
      "jackielii/tap/skhd-zig"
    ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.skhd ];
  };

  flake.modules.homeManager.skhd =
    {
      lib,
      osConfig,
      pkgs,
      ...
    }:
    {
      manualSetup.skhd = [ "Run `${osConfig.homebrew.prefix}/bin/skhd --start-service`." ];

      xdg.configFile.skhd = {
        source = pkgs.linkFarm "skhd-config" {
          skhdrc = pkgs.concatText "skhdrc" [
            (pkgs.writeText "skhdrc-shell" ''
              .shell "${lib.getExe pkgs.dash}"
            '')
            ./skhdrc
          ];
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
