{ config, inputs, ... }:
let
  primaryUser = config.users.kutsan;
in
{
  flake.darwinConfigurations = inputs.self.lib.mkDarwin {
    system = "aarch64-darwin";
    host = "darwin-work";
  };

  flake.modules.darwin.darwin-work =
    { config, ... }:
    {
      imports = with inputs.self.modules.darwin; [
        system-desktop
        work
      ];

      systemConstants.primaryUser = primaryUser;

      system.defaults.dock = {
        persistent-apps = [
          "/System/Applications/Apps.app"
          "/Applications/Google Chrome.app"
          "/System/Applications/Notes.app"
          "/System/Applications/Calendar.app"
          "/Applications/Slack.app"
          "/System/Applications/Mail.app"
          "/System/Applications/Music.app"
          "/Applications/Ghostty.app"
          "/Applications/Zed.app"
        ];

        persistent-others = [
          {
            folder = {
              path = "${config.system.primaryUserHome}/Downloads";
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
