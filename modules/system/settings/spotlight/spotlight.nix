{
  flake.modules.darwin.spotlight = {
    home-manager.sharedModules = [
      (
        { config, ... }:
        {
          manualSetup.spotlight = [
            "In **System Settings > Spotlight > Search Privacy**, add the folder `${config.xdg.userDirs.projects}`."
          ];
        }
      )
    ];
  };
}
