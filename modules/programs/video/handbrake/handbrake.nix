{
  flake.modules.darwin.handbrake =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.handbrake ];

      system.defaults.CustomUserPreferences."fr.handbrake.HandBrake".SUEnableAutomaticChecks = false;
    };
}
