{
  flake.modules.homeManager.zsh =
    { config, lib, ... }:
    {
      options.zsh.keyBindings =
        lib.genAttrs
          [
            "command"
            "emacs"
            "isearch"
            "vicmd"
            "viins"
            "viopp"
            "visual"
          ]
          (
            keymap:
            lib.mkOption {
              type = lib.types.attrsOf lib.types.str;
              default = { };
              description = "Widgets bound to key sequences in the `${keymap}` keymap.";
            }
          );

      config.programs.zsh.initContent = lib.mkOrder config.zsh.loadOrder.lineEditor.keyBindings (
        lib.concatLines (
          lib.concatLists (
            lib.mapAttrsToList (
              keymap:
              lib.mapAttrsToList (
                keys: widget: "bindkey -M ${keymap} ${lib.escapeShellArg keys} ${lib.escapeShellArg widget}"
              )
            ) config.zsh.keyBindings
          )
        )
      );
    };
}
