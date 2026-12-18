{
  flake.modules.homeManager.zsh = {
    programs.zsh = {
      # Use vi emulation mode.
      defaultKeymap = "viins";

      localVariables = {
        # The time the shell waits, for another key to be pressed in hundredths of a second (200ms).
        KEYTIMEOUT = 20;
      };
    };

    zsh.keyBindings = {
      # Insert Mode
      viins = {
        "^K" = "up-history";
        "^J" = "down-history";
        "^P" = "up-history";
        "^N" = "down-history";
        "^F" = "vi-forward-char";
        "^U" = "backward-kill-line";
        "^?" = "backward-delete-char";
        "^[[3~" = "delete-char";
      };

      # Normal Mode
      vicmd = {
        j = "down-line"; # Override `down-line-or-history`.
        k = "up-line"; # Override `up-line-or-history`.
      };
    };
  };
}
