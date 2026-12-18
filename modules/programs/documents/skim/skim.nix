{
  flake.modules.darwin.skim =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.skimpdf ];

      system.defaults.CustomUserPreferences."net.sourceforge.skim-app.skim".SUEnableAutomaticChecks =
        false;
    };
}
