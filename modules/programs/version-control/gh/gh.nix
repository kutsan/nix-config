let
  sharedModule =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        gh
      ];
    };
in
{
  flake.modules.nixos.gh = sharedModule;
  flake.modules.darwin.gh = sharedModule;

  flake.modules.homeManager.personal.manualSetup.gh = [ "Run `gh auth login`." ];
}
