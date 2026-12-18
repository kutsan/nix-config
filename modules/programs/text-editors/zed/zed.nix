{ inputs, ... }:
let
  sharedModule =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.zed-editor ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.zed ];
    };
in
{
  flake.modules.nixos.zed = sharedModule;

  flake.modules.darwin.zed = {
    imports = [ sharedModule ];

    defaultApplications.textEditor = "dev.zed.Zed";
  };

  flake.modules.homeManager.zed = {
    home.sessionVariables.GUI_EDITOR = "zeditor";

    programs.zed-editor = {
      enable = true;
      package = null;

      mutableUserSettings = false;
      mutableUserKeymaps = false;

      themes.poisonbloom = inputs.poisonbloom.lib.themes.zed.path;
    };
  };
}
