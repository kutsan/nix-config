{ inputs, ... }:
{
  flake.modules.darwin.homebrew =
    { config, pkgs, ... }:
    {
      imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

      nix-homebrew = {
        enable = true;
        user = config.systemConstants.primaryUser.username;
        mutableTaps = false;
        taps = {
          "homebrew/homebrew-core" = pkgs.emptyDirectory; # Homebrew looks for it even without formulae.
          "homebrew/homebrew-cask" = inputs.homebrew-cask;
          "docker/homebrew-tap" = inputs.homebrew-docker;
          "jackielii/homebrew-tap" = inputs.homebrew-jackielii;
        };
        extraEnv = {
          HOMEBREW_CLEANUP_MAX_AGE_DAYS = toString 7;
          HOMEBREW_CLEANUP_PERIODIC_FULL_DAYS = toString 7;
          HOMEBREW_DISPLAY_INSTALL_TIMES = toString true;
          HOMEBREW_NO_ANALYTICS = toString true;
          HOMEBREW_NO_EMOJI = toString true;
          HOMEBREW_NO_ENV_HINTS = toString true;
          HOMEBREW_NO_INSTALL_FROM_API = toString true; # Use the pinned homebrew-cask
          HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS = toString true; # Leave self-updating apps alone
        };
      };

      homebrew = {
        enable = true;
        onActivation = {
          cleanup = "uninstall";
          upgrade = true;
        };
        taps = builtins.attrNames config.nix-homebrew.taps;
      };

      # nix-homebrew writes .managed_by_nix_darwin into the prefix once it has set it up.
      system.checks.text = ''
        if [[ -e ${config.homebrew.prefix} && ! -e ${config.homebrew.prefix}/.managed_by_nix_darwin ]]; then
          printf >&2 '\e[1;31merror: Homebrew is already installed, aborting activation\e[0m\nUninstall it with all its packages, remove %s and switch again.\n' ${config.homebrew.prefix}
          exit 2
        fi
      '';
    };
}
