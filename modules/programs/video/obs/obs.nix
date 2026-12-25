{
  flake.modules.darwin.obs =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.obs ];

      system.defaults.CustomUserPreferences."com.obsproject.obs-studio".SUEnableAutomaticChecks = false;
    };
}
