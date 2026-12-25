{
  flake.modules.darwin.netnewswire =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.netnewswire ];

      home-manager.sharedModules = [
        {
          manualSetup.netnewswire = [
            "In **NetNewsWire > Settings > Advanced**, turn off **Check automatically**."
          ];
        }
      ];
    };
}
