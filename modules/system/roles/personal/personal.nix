{ inputs, ... }:
let
  sharedModule = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.personal ];
  };
in
{
  flake.modules.nixos.personal = sharedModule;

  flake.modules.darwin.personal = {
    imports = [
      sharedModule
    ]
    ++ (with inputs.self.modules.darwin; [
      asimov
      audacity
      backblaze
      blender
      discord
      goodlinks
      handbrake
      hyperduck
      ledger-wallet
      netnewswire
      obs
      orcaslicer
      parachute-backup
      tasks
      transmission
    ]);

    home-manager.sharedModules = [
      {
        manualSetup.system-desktop = [
          "Sign in to your Apple Account."
          "Turn on unlocking with Apple Watch."
          "Set up Time Machine."
        ];
      }
    ];
  };

  flake.modules.homeManager.personal = { };
}
