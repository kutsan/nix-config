{ inputs, ... }:
{
  flake.modules.darwin.homebrew =
    { config, pkgs, ... }:
    {
      imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

      nix-homebrew = {
        enable = true;
        user = config.systemConstants.primaryUser.username;
        autoMigrate = true;
        mutableTaps = false;
        taps = {
          "homebrew/homebrew-core" = pkgs.emptyDirectory; # Homebrew looks for it even without formulae.
          "homebrew/homebrew-cask" = inputs.homebrew-cask;
          "docker/homebrew-tap" = inputs.homebrew-docker;
          "jackielii/homebrew-tap" = inputs.homebrew-jackielii;
        };
        extraEnv = {
          HOMEBREW_CLEANUP_MAX_AGE_DAYS = "7";
          HOMEBREW_CLEANUP_PERIODIC_FULL_DAYS = "7";
          HOMEBREW_DISPLAY_INSTALL_TIMES = "1";
          HOMEBREW_NO_ANALYTICS = "1";
          HOMEBREW_NO_EMOJI = "1";
          HOMEBREW_NO_ENV_HINTS = "1";
          HOMEBREW_NO_INSTALL_FROM_API = "1"; # Use the pinned homebrew-cask
          HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS = "1"; # Leave self-updating apps alone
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
    };
}
