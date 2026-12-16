{
  flake.modules.darwin.transmission =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.transmission_4-mac ];

      system.defaults.CustomUserPreferences."org.m0k.transmission".SUEnableAutomaticChecks = false;
    };
}
