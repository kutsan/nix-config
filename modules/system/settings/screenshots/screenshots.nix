{
  flake.modules.darwin.screenshots =
    { config, ... }:
    let
      inherit (config.home-manager.users.${config.systemConstants.primaryUser.username}.xdg) userDirs;

      screenshotsFolder = "${userDirs.pictures}/Screenshots";

      darwinSystemDefaults = {
        screencapture.location = screenshotsFolder;
        CustomUserPreferences."com.apple.screencapture" = {
          location-screenshot = screenshotsFolder;
          location-screenrecording = screenshotsFolder;
        };
      };
    in
    {
      system.defaults = darwinSystemDefaults;

      home-manager.sharedModules = [
        {
          home.file."${screenshotsFolder}/.keep".text = "";

          xdg.stateFile."nix-config/darwin-system-defaults/screenshots.json" = {
            text = builtins.toJSON darwinSystemDefaults;
            onChange = ''
              /usr/bin/killall -q SystemUIServer || true
            '';
          };
        }
      ];
    };
}
