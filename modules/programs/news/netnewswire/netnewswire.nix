{
  flake.modules.darwin.netnewswire =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.netnewswire ];

      system.defaults.CustomUserPreferences."com.ranchero.NetNewsWire-Evergreen".SUEnableAutomaticChecks =
        false;
    };
}
