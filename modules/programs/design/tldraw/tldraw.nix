{ inputs, ... }:
{
  flake.modules.darwin.tldraw =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.tldraw ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.tldraw ];
    };

  flake.modules.homeManager.tldraw =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      settings.userPreferences.autoCheckUpdates = false;
    in
    {
      home.activation.tldrawConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] (
        lib.hm.generators.mkImpureConfigMerger {
          inherit pkgs;
          format = "json";
          empty = "{}";
          jqOperation = "$dynamic * $static";
          path = "${config.home.homeDirectory}/Library/Application Support/tldraw/config.json";
          staticSettings = (pkgs.formats.json { }).generate "tldraw-config.json" settings;
        }
      );
    };
}
