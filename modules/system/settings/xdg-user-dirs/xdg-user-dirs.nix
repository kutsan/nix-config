{
  flake.modules.darwin.xdg-user-dirs = {
    home-manager.sharedModules = [
      (
        { config, ... }:
        {
          xdg.userDirs = {
            videos = "${config.home.homeDirectory}/Movies";
            templates = null;
          };
        }
      )
    ];
  };

  flake.modules.homeManager.xdg-user-dirs = {
    xdg.userDirs = {
      enable = true;
      setSessionVariables = true;
      createDirectories = true;
    };
  };
}
