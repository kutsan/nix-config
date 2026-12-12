{
  flake.modules.darwin.screenshots =
    { config, ... }:
    let
      inherit (config.home-manager.users.${config.systemConstants.primaryUser.username}.xdg) userDirs;

      darwinSystemDefaults = {
        screencapture.location = "${userDirs.pictures}/Screenshots";
      };
    in
    {
      system.defaults = darwinSystemDefaults;

      home-manager.sharedModules = [
        {
          home.file."${darwinSystemDefaults.screencapture.location}/.keep".text = "";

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
