{
  flake.modules.homeManager.lazygit =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.lazygit = {
        enable = true;

        # lazygit runs its sh commands in the shell from `SHELL` and has no setting for it.
        package = pkgs.symlinkJoin {
          inherit (pkgs.lazygit) name meta;
          paths = [ pkgs.lazygit ];
          nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
          postBuild = ''
            wrapProgram "$out/bin/lazygit" --set SHELL ${lib.getExe pkgs.dash}
          '';
        };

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

          update.days = 0;
        };
      };

      home.checks = [
        (pkgs.runCommand "check-lazygit-config" { nativeBuildInputs = [ pkgs.jsonschema-cli ]; } ''
          # jsonschema-cli reads a file as YAML only when its name says so.
          ln --symbolic ${config.home.file."${config.xdg.configHome}/lazygit/config.yml".source} config.yml
          jsonschema-cli validate ${pkgs.lazygit.src}/schema/config.json --instance config.yml
          touch -- "$out"
        '')
      ];
    };
}
