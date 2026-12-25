{
  flake.modules.darwin.figma =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.figma ];

      system.defaults.CustomUserPreferences."com.figma.Desktop".DisableUpdater = true;

      home-manager.sharedModules = [
        {
          manualSetup.figma = [
            "Sign in to Figma."
          ];
        }
      ];
    };
}
