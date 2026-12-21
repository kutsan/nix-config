{ inputs, ... }:
{
  perSystem.luaTypeDefinitions.REX_TYPES = "${inputs.rex-luals}/library";

  flake.modules.darwin.rex =
    { config, pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.rex-terminal ];

      system.defaults.CustomUserPreferences."com.superlogical.rex" = {
        RexAppUpdateAutomation = "notify";
        SUAutomaticallyUpdate = false;
        SUEnableAutomaticChecks = false;
        "Workspace.terminalFontName" =
          builtins.head
            config.home-manager.users.${config.systemConstants.primaryUser.username}.fonts.fontconfig.defaultFonts.monospace;
        "Workspace.terminalFontPointSize" = 17;
        "Workspace.terminalCellHeightPercent" = 35;
        "Workspace.terminalCursorBlinkIntervalMilliseconds" = 0;
        "Workspace.terminalCursorBlinkUsesCustomInterval" = false;
        "Workspace.terminalOptionKeyBehavior" = "leftActsAsAlt";
        "Workspace.terminalPaddingColor" = "extend-always";
        "Workspace.terminalUsesDisplayP3" = true;
        "Workspace.tabStyle" = "vertical";
        "Workspace.tabBarEdge" = "bottom";
        "Workspace.toolbarBehavior" = "onHover";
        "Workspace.paneDensity" = "compact";
        "Workspace.paneHeaderVisibility" = "onHover";
        "Workspace.showsPaneHeaders" = false;
        "Workspace.shellIconTheme" = "themed";
      };

      home-manager.sharedModules = [ inputs.self.modules.homeManager.rex ];
    };

  flake.modules.homeManager.rex = {
    xdg.configFile = {
      "rex/init.lua".source = ./init.lua;
      "rex/themes".source = inputs.poisonbloom.lib.themes.ghostty.path;
    };
  };
}
