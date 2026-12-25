{
  flake.modules.darwin.neodisk =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.neodisk ];

      system.defaults.CustomUserPreferences."com.lucastakayasu.Neodisk".SUEnableAutomaticChecks = false;
    };
}
