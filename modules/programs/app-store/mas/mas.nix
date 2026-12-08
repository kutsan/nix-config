let
  apps = {
    "Blackmagic Disk Speed Test" = 425264550;
    Codepoint = 6444068649;
    Compressor = 6746516157;
    GarageBand = 682658836;
    GoodLinks = 1474335294;
    "Hand Mirror" = 1502839586;
    HomePass = 1330266650;
    Hyperduck = 6444667067;
    "iA Writer" = 775737590;
    iMovie = 408981434;
    Keynote = 361285480;
    "Logic Pro" = 1615087040;
    "Mic Drop" = 1489816366;
    Numbers = 361304891;
    Pages = 361309726;
    "Parachute Backup" = 6748614170;
    Photomator = 1444636541;
    "Pixelmator Pro" = 6746662575;
    Slack = 803453959;
    "Swift Playground" = 1496833156;
    Tasks = 1502903102;
    "uBlock Origin Lite" = 6745342698;
    WhatsApp = 310633997;
    WireGuard = 1451685025;
    Xcode = 497799835;
  };
in
{
  flake.modules.darwin.mas =
    { lib, pkgs, ... }:
    let
      appNames = lib.sort (a: b: lib.toLower a < lib.toLower b) (lib.attrNames apps);
    in
    {
      environment.systemPackages = with pkgs; [
        mas
      ];

      home-manager.sharedModules = [
        { manualSetup.mas = [ "Install App Store apps: ${lib.concatStringsSep ", " appNames}." ]; }
      ];
    };
}
