{ inputs, lib, ... }:
let
  darwinModifiers = {
    ctrl = 262144;
    option = 524288;
    cmd = 1048576;
  };

  darwinKeys = {
    d = {
      character = 100;
      code = 2;
    };
    m = {
      character = 109;
      code = 46;
    };
    space = {
      character = 32;
      code = 49;
    };
    escape = {
      character = 65535;
      code = 53;
    };
  };

  darwinShortcut =
    { keys, enabled }:
    let
      names = lib.splitString "+" keys;
      key = darwinKeys.${lib.last names};
      modifiers = lib.foldl' (sum: name: sum + darwinModifiers.${name}) 0 (lib.init names);
    in
    {
      inherit enabled;
      value = {
        parameters = [
          key.character
          key.code
          modifiers
        ];
        type = "standard";
      };
    };

  darwinSystemDefaults = {
    NSGlobalDomain.AppleKeyboardUIMode = 2;
    hitoolbox.AppleFnUsageType = "Do Nothing";

    CustomUserPreferences = {
      "com.apple.HIToolbox" = {
        AppleSelectedInputSources = [
          {
            "Bundle ID" = "com.apple.PressAndHold";
            InputSourceKind = "Non Keyboard Input Method";
          }
          # The id and name of the <keyboard> element in `"ABC User.keylayout"` file
          {
            InputSourceKind = "Keyboard Layout";
            "KeyboardLayout ID" = -2080;
            "KeyboardLayout Name" = "ABC – User";
          }
        ];

        AppleCurrentKeyboardLayoutInputSourceID = "org.unknown.keylayout.ABC–User";
      };

      "com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
        # Dock > Turn Dock hiding on/off
        "52" = darwinShortcut {
          keys = "cmd+option+d";
          enabled = false;
        };
        # Input Sources > Select the previous input source
        "60" = darwinShortcut {
          keys = "ctrl+space";
          enabled = false;
        };
        # Input Sources > Select next source in Input menu
        "61" = darwinShortcut {
          keys = "ctrl+option+space";
          enabled = false;
        };
        # Windows > Minimize
        "233" = darwinShortcut {
          keys = "cmd+m";
          enabled = false;
        };
        # Mission Control > Game Overlay
        "260" = darwinShortcut {
          keys = "cmd+escape";
          enabled = false;
        };
      };
    };
  };
in
{
  flake.modules.darwin.keyboard = {
    system.keyboard = {
      enableKeyMapping = true;
      remapCapsLockToEscape = true;
    };

    system.defaults = darwinSystemDefaults;

    home-manager.sharedModules = [
      inputs.self.modules.homeManager.keyboard
      {
        xdg.stateFile."nix-config/darwin-system-defaults/keyboard.json" = {
          text = builtins.toJSON darwinSystemDefaults;
          onChange = ''
            /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
          '';
        };
      }
    ];
  };

  flake.modules.homeManager.keyboard =
    { lib, pkgs, ... }:
    let
      keyboardLayoutFiles = lib.fileset.toSource {
        root = ./layouts;
        fileset = lib.fileset.fileFilter (file: file.hasExt "keylayout") ./layouts;
      };
    in
    {
      home.activation.keyboardLayouts = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run ${lib.getExe' pkgs.coreutils "mkdir"} --parents -- "$HOME/Library/Keyboard Layouts"
        run ${lib.getExe pkgs.rsync} ''${VERBOSE_ARG:+"$VERBOSE_ARG"} --archive --delete --chmod=u+w -- \
          ${keyboardLayoutFiles}/ "$HOME/Library/Keyboard Layouts/"
      '';
    };
}
