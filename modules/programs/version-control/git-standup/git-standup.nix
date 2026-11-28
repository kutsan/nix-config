{ inputs, ... }:
let
  sharedModule =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        git-standup
      ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.git-standup ];
    };
in
{
  flake.modules.nixos.git-standup = sharedModule;
  flake.modules.darwin.git-standup = sharedModule;

  flake.modules.homeManager.git-standup =
    { lib, pkgs, ... }:
    {
      programs.git.settings.alias.recent = "!${lib.getExe pkgs.git-standup} -d 3 -sgc";
    };
}
