{ config, inputs, ... }:
let
  primaryUser = config.users.kutsan;
in
{
  flake.darwinConfigurations = inputs.self.lib.mkDarwin {
    system = "aarch64-darwin";
    host = "darwin";
  };

  flake.modules.darwin.darwin =
    { config, ... }:
    let
      homeManagerUser = config.home-manager.users.${config.systemConstants.primaryUser.username};
    in
    {
      imports = with inputs.self.modules.darwin; [
        system-desktop
      ];

      systemConstants.primaryUser = primaryUser;

      system.defaults.dock = {
        persistent-apps = [
          "/System/Applications/Apps.app"
          "/Applications/Google Chrome.app"
          "/System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app"
          "/System/Applications/Reminders.app"
          "/System/Applications/Notes.app"
          "/Applications/iA Writer.app"
          "/System/Applications/Calendar.app"
          "/System/Applications/Messages.app"
          "/System/Applications/Mail.app"
          "/Applications/Nix Apps/NetNewsWire.app"
          "/Applications/GoodLinks.app"
          "/System/Applications/Music.app"
          "/Applications/Nix Apps/Zed.app"
          "${homeManagerUser.home.homeDirectory}/${homeManagerUser.targets.darwin.copyApps.directory}/Ghostty.app"
        ];

        persistent-others = [
          {
            folder = {
              path = homeManagerUser.xdg.userDirs.download;
              arrangement = "date-added";
              displayas = "stack";
              showas = "grid";
            };
          }
        ];
      };

      system.stateVersion = 7;
    };
}
