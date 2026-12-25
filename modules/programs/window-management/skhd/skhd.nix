{ inputs, ... }:
{
  flake.modules.darwin.skhd =
    { pkgs, ... }:
    {
      launchd.user.agents.skhd.serviceConfig = {
        ProgramArguments = [ "${pkgs.local.skhd-zig}/Applications/skhd.app/Contents/MacOS/skhd" ];
        KeepAlive = true;
        ProcessType = "Interactive";
      };

      home-manager.sharedModules = [ inputs.self.modules.homeManager.skhd ];
    };

  flake.modules.homeManager.skhd =
    { lib, pkgs, ... }:
    {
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
        # SIGUSR1 makes skhd read its config again
        onChange = ''
          /usr/bin/pkill -USR1 -x skhd || true
        '';
      };
    };
}
