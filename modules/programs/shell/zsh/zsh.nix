{ inputs, ... }:
let
  sharedModule = {
    programs.zsh = {
      enable = true;
      enableGlobalCompInit = false;
      promptInit = "";
    };

    home-manager.sharedModules = [ inputs.self.modules.homeManager.zsh ];
  };
in
{
  flake.modules.nixos.zsh = sharedModule;

  flake.modules.darwin.zsh =
    { pkgs, ... }:
    {
      imports = [ sharedModule ];

      environment.shells = [ pkgs.zsh ];

      # Zsh's `log` builtin hides macOS's `/usr/bin/log`.
      programs.zsh.interactiveShellInit = "disable log";
    };

  flake.modules.homeManager.zsh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      options.zsh.loadOrder = lib.mkOption {
        type = lib.types.attrsOf (lib.types.attrsOf lib.types.int);
        readOnly = true;
        internal = true;
        description = "Where each part of the zsh configuration loads in `programs.zsh.initContent`.";
        default = {
          lineEditor = {
            keyBindings = 970;
          };

          plugins = {
            pure = 1010;
            fzfTab = 1020;
            autoSuggestions = 1030;
            autoPair = 1040;
            fastSyntaxHighlighting = 1210;
          };
        };
      };

      config = {
        programs.zsh = {
          enable = true;

          # The system module installs zsh, so the profile doesn't need a second copy.
          package = null;
        };

        home.checks = [
          (pkgs.runCommand "check-zsh-config" { nativeBuildInputs = [ pkgs.zsh ]; } ''
            ${lib.concatMapStrings
              (file: ''
                zsh --no-exec ${file}
              '')
              (
                map (file: file.source) (
                  lib.filter (file: lib.hasPrefix ".z" (baseNameOf file.target)) (lib.attrValues config.home.file)
                )
                ++ lib.filter (file: lib.hasSuffix ".zsh" (baseNameOf file)) (lib.filesystem.listFilesRecursive ./.)
              )
            }
            touch -- "$out"
          '')
        ];
      };
    };
}
