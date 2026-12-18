{ inputs, ... }:
{
  flake.modules.nixos.system-desktop = {
    imports = with inputs.self.modules.nixos; [
      system-cli

      fonts
      github
      proxyman
      sbx
      zed
    ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.system-desktop ];
  };

  flake.modules.darwin.system-desktop = {
    imports = with inputs.self.modules.darwin; [
      system-cli

      apple-keynote
      apple-mail
      apple-numbers
      apple-pages
      apple-preview
      apple-quicktime-player
      asimov
      audacity
      backblaze
      blender
      claude
      datagrip
      desktop-environment
      discord
      docker-desktop
      figma
      file-manager
      fonts
      ghostty
      github
      goodlinks
      google-chrome
      hand-mirror
      handbrake
      hyperduck
      iina
      insta360-link-controller
      keepingyouawake
      keyboard
      ledger-wallet
      mas
      mole-cleaner
      neodisk
      netnewswire
      obs
      orcaslicer
      parachute-backup
      proxyman
      qmk
      rex
      sbx
      screenshots
      sf-symbols
      sketchybar
      skhd
      skim
      spotlight
      tasks
      tldraw
      transmission
      ukelele
      wallpapers
      yabai
      zed
    ];

    system.defaults.CustomUserPreferences = {
      "com.apple.onetimepasscodes".DeleteVerificationCodes = true;
      "com.apple.suggestions".AppCanShowSiriSuggestionsBlacklist = [ "com.apple.AddressBook" ];
    };

    home-manager.sharedModules = [
      inputs.self.modules.homeManager.system-desktop
      {
        manualSetup.system-desktop = [
          "Turn on FileVault."
          "In **System Settings > Accessibility > Zoom**, turn on **Use scroll gesture with modifier keys to zoom**."
          "In **System Settings > Lock Screen**, set **Require password after screen saver begins** to **Immediately**."
          "Sign in to your Apple Account."
          "In **System Settings > Apple Account > iCloud > iCloud Drive**, turn on **Desktop & Documents Folders**."
          "Turn on unlocking with Apple Watch."
          "Set up Time Machine."
        ];
      }
    ];
  };

  flake.modules.homeManager.system-desktop = {
    imports = with inputs.self.modules.homeManager; [
      wallpapers
    ];

    programs.mcp.enable = true;
  };
}
