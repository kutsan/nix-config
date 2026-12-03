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
    let
      shareToAirdropScript = pkgs.writeShellApplication {
        name = "share-to-airdrop";
        runtimeInputs = [ pkgs.local.macos-airdrop-url ];
        text = builtins.readFile ./scripts/share-to-airdrop.sh;
      };
    in
    {
      manualSetup.skhd = [ "Run `skhd --start-service`." ];

      xdg.configFile.skhd = {
        source = pkgs.linkFarm "skhd-config" {
          skhdrc = ./skhdrc;
          config = ./config;
          "scripts/save-to-goodlinks.sh" = ./scripts/save-to-goodlinks.sh;
          "scripts/share-to-airdrop.sh" = lib.getExe shareToAirdropScript;
        };
        onChange = ''
          if /usr/bin/pgrep -qx skhd; then
            PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH" ${osConfig.homebrew.prefix}/bin/skhd --restart-service
          fi
        '';
      };
    };
}
