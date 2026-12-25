{ inputs, ... }:
{
  flake.modules.darwin.docker-desktop =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.docker-desktop ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.docker-desktop ];
    };

  flake.modules.homeManager.docker-desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      settings.DisableUpdate = true;
    in
    {
      manualSetup.docker-desktop = [ "Open Docker Desktop and finish its setup." ];

      home.activation.dockerDesktopSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] (
        lib.hm.generators.mkImpureConfigMerger {
          inherit pkgs;
          format = "json";
          empty = "{}";
          jqOperation = "$dynamic * $static";
          path = "${config.home.homeDirectory}/Library/Group Containers/group.com.docker/settings-store.json";
          staticSettings = (pkgs.formats.json { }).generate "docker-desktop-settings-store.json" settings;
        }
      );

      programs.zsh.initContent = lib.mkOrder 560 ''
        fpath=(
          "$HOME/.docker/completions"
          $fpath
        )
      '';
    };
}
