{ inputs, ... }:
let
  wallpaperFolderPath = userDirs: "${userDirs.pictures}/Wallpapers";
in
{
  flake.modules.darwin.wallpapers = {
    home-manager.sharedModules = [
      (
        { config, ... }:
        {
          manualSetup.wallpapers = [
            "In **System Settings > Wallpaper**, add the folder `${wallpaperFolderPath config.xdg.userDirs}`, pick a wallpaper from it and turn on **Show on all Spaces**."
          ];
        }
      )
    ];
  };

  flake.modules.homeManager.wallpapers =
    { config, ... }:
    {
      home.file.${wallpaperFolderPath config.xdg.userDirs}.source =
        inputs.kutsan-wallpapers.lib.wallpapers;
    };
}
