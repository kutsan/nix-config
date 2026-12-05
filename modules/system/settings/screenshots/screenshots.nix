let
  screenshotFolderPath = "Pictures/Screenshots";
in
{
  flake.modules.darwin.screenshots =
    { config, ... }:
    let
      darwinSystemDefaults = {
        screencapture.location = "${config.system.primaryUserHome}/${screenshotFolderPath}";
      };
    in
    {
      system.defaults = darwinSystemDefaults;

      home-manager.sharedModules = [
        {
          home.file."${screenshotFolderPath}/.keep".text = "";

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
