let
  darwinSystemDefaults = {
    dock = {
      autohide = true;
      mineffect = "scale";
      mru-spaces = false;
      # The bottom right corner opens a Quick Note by default
      wvous-br-corner = 1;
    };

    WindowManager.EnableStandardClickToShowDesktop = false;

    controlcenter.BatteryShowPercentage = true;

    NSGlobalDomain = {
      _HIHideMenuBar = true;
      AppleIconAppearanceTheme = "ClearAutomatic";
      AppleShowScrollBars = "WhenScrolling";
    };

    CustomUserPreferences.NSGlobalDomain = {
      AppleAccentColor = -1;
      AppleAquaColorVariant = 6;
      AppleMenuBarVisibleInFullscreen = false;
      SLSMenuBarUseBlurredAppearance = true;
    };
  };
in
{
  flake.modules.darwin.desktop-environment = {
    system.defaults = darwinSystemDefaults;

    home-manager.sharedModules = [
      {
        xdg.stateFile."nix-config/darwin-system-defaults/desktop-environment.json" = {
          text = builtins.toJSON darwinSystemDefaults;
          onChange = ''
            /usr/bin/killall -q ControlCenter SystemUIServer WindowManager || true
          '';
        };

        manualSetup.desktop-environment = [
          "Remove the desktop widgets."
          "Add the Notification Center widgets."
          "Adjust the Control Center and menu bar layout."
        ];
      }
    ];
  };
}
