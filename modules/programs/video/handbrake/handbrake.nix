{
  flake.modules.darwin.handbrake =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.handbrake ];

      home-manager.sharedModules = [
        {
          manualSetup.handbrake = [
            "In **HandBrake > Settings > General**, turn off **Automatically check for updates weekly**."
          ];
        }
      ];
    };
}
