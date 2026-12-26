{ inputs, lib, ... }:
let
  darwinShortcutKeys = {
    modifiers = {
      shift = 131072;
      ctrl = 262144;
      option = 524288;
      cmd = 1048576;
    };
    keys = {
      n = {
        character = 110;
        code = 45;
      };
    };
  };

  darwinSymbolicHotkeyIds = {
    missionControl = {
      showNotificationCenter = 163;
      quickNote = 190;
      gameOverlay = 260;
    };
    dock.toggleDockHiding = 52;
    windows.minimize = 233;
    inputSources = {
      selectPreviousInputSource = 60;
      selectNextSourceInInputMenu = 61;
    };
  };

  darwinSymbolicHotkeys = {
    missionControl = {
      showNotificationCenter = "option+shift+n";
      quickNote = null;
      gameOverlay = null;
    };
    dock.toggleDockHiding = null;
    windows.minimize = null;
    inputSources = {
      selectPreviousInputSource = null;
      selectNextSourceInInputMenu = null;
    };
  };

  darwinShortcut =
    keys:
    if keys == null then
      { enabled = false; }
    else
      let
        names = lib.splitString "+" keys;
        key = darwinShortcutKeys.keys.${lib.last names};
        modifiers = lib.foldl' (sum: name: sum + darwinShortcutKeys.modifiers.${name}) 0 (lib.init names);
      in
      {
        enabled = true;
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
    # Tab moves focus through every control, not only text fields and lists.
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

      "com.apple.symbolichotkeys".AppleSymbolicHotKeys = lib.listToAttrs (
        lib.concatLists (
          lib.mapAttrsToList (
            category:
            lib.mapAttrsToList (
              action: keys:
              lib.nameValuePair (toString darwinSymbolicHotkeyIds.${category}.${action}) (darwinShortcut keys)
            )
          ) darwinSymbolicHotkeys
        )
      );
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
