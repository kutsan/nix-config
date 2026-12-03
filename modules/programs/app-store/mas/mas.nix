let
  mkInstallModule = apps: {
    home-manager.sharedModules = [
      { manualSetup.mas = [ "Install App Store apps: ${builtins.concatStringsSep ", " apps}." ]; }
    ];
  };
in
{
  flake.modules.darwin.mas =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        mas
      ];
    };

  flake.modules.darwin.personal = mkInstallModule [
    "Blackmagic Disk Speed Test"
    "Codepoint"
    "Compressor"
    "GarageBand"
    "GoodLinks"
    "Hand Mirror"
    "HomePass"
    "Hyperduck"
    "iA Writer"
    "iMovie"
    "Keynote"
    "Logic Pro"
    "Mic Drop"
    "Numbers"
    "Pages"
    "Parachute Backup"
    "Photomator"
    "Pixelmator Pro"
    "Slack"
    "Swift Playground"
    "Tasks"
    "uBlock Origin Lite"
    "WhatsApp"
    "WireGuard"
    "Xcode"
  ];

  flake.modules.darwin.work = mkInstallModule [
    "Hand Mirror"
    "Keynote"
    "Numbers"
    "Pages"
    "Slack"
    "Xcode"
  ];
}
