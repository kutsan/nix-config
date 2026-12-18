{
  flake.modules.homeManager.lazygit =
    { config, lib, ... }:
    {
      programs.lazygit = {
        enable = true;

        settings = {
          gui = {
            scrollHeight = 10;
            expandFocusedSidePanel = true;
            enlargedSideViewLocation = "top";
            theme = {
              activeBorderColor = [ "blue" ];
              inactiveBorderColor = [ "black" ];
              searchingActiveBorderColor = [ "cyan" ];
              optionsTextColor = [ "black" ];
              selectedLineBgColor = [ "black" ];
              inactiveViewSelectedLineBgColor = [ "bold" ];
              cherryPickedCommitFgColor = [ "blue" ];
              cherryPickedCommitBgColor = [ "cyan" ];
              markedBaseCommitFgColor = [ "blue" ];
              markedBaseCommitBgColor = [ "yellow" ];
              unstagedChangesColor = [ "red" ];
              defaultFgColor = [ "default" ];
            };
            showCommandLog = false;
            showBottomLine = false;
            nerdFontsVersion = toString 3;
            spinner = {
              frames = [
                "⠦"
                "⠖"
                "⠲"
                "⠴"
              ];
              rate = 100;
            };
            statusPanelView = "allBranchesLog";
          };

          git = {
            diffRenderers = [
              {
                command = "${lib.getExe config.programs.delta.package} --paging=never --features=split";
                colorArg = "always";
              }
              {
                command = "${lib.getExe config.programs.delta.package} --paging=never --features=unified";
                colorArg = "always";
              }
            ];
            branchLogCmd = "git l --color=always --remotes {{branchName}} --";
            allBranchesLogCmds = [ "git la --color=always" ];
          };

          notARepository = "quit";

          promptToReturnFromSubprocess = false;
        };
      };
    };
}
