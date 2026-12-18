let
  sharedModule =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.proxyman ];

      nixpkgs.config.allowUnfreePackages = [ "proxyman" ];
    };
in
{
  flake.modules.nixos.proxyman = sharedModule;

  flake.modules.darwin.proxyman = {
    imports = [ sharedModule ];

    system.defaults.CustomUserPreferences."com.proxyman.NSProxy".SUEnableAutomaticChecks = false;

    home-manager.sharedModules = [
      {
        manualSetup.proxyman = [
          "Open Proxyman, install its helper tool and trust its root certificate."
        ];
      }
    ];
  };
}
