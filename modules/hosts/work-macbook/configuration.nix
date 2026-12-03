{ inputs, ... }:
{
  flake.modules.darwin.work-macbook =
    { config, ... }:
    {
      imports = with inputs.self.modules.darwin; [
        system-desktop
        work
      ];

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
