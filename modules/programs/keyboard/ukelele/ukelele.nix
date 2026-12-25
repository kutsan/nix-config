{
  flake.modules.darwin.ukelele =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.ukelele ];

      system.defaults.CustomUserPreferences."org.sil.ukelele".SUEnableAutomaticChecks = false;
    };
}
