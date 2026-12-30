{ inputs, ... }:
{
  flake.modules.homeManager.atuin =
    { config, pkgs, ... }:
    {
      manualSetup.atuin = [ "Run `atuin login` and leave the encryption key blank." ];

      sops.secrets.atuin-key = {
        sopsFile = "${inputs.self}/secrets/atuin-key.yaml";
        path = "${config.programs.atuin.settings.data_dir}/key";
      };

      programs.atuin = {
        enable = true;

        settings = {
          # Interface
          style = "compact";
          inline_height = 10;
          show_help = false;
          show_tabs = false;
          show_preview = false;
          show_whats_new = false;

          # Search & Filter
          workspaces = true;
          filter_mode_shell_up_key_binding = "session";
          search.shells = "all";

          # Behavior
          enter_accept = false;
          keymap_mode = "vim-insert";
          keymap.vim-insert = {
            ctrl-j = "noop";
            ctrl-k = "noop";
          };

          # Storage
          data_dir = "${config.xdg.dataHome}/atuin";
        };
      };

      # Disable zsh's own history file, since atuin keeps the history.
      programs.zsh.history.save = 0;
      programs.zsh.initContent = ''
        unset HISTFILE
      '';

      programs.nushell.extraConfig = "source ${./atuin.nu}";

      programs.fzf.historyWidget.command = "";

      home.checks = [
        (pkgs.runCommand "check-atuin-config"
          {
            nativeBuildInputs = [
              config.programs.atuin.package
              pkgs.writableTmpDirAsHomeHook
            ];
          }
          ''
            mkdir config
            ln --symbolic ${config.xdg.configFile."atuin/config.toml".source} config/config.toml
            ATUIN_CONFIG_DIR=config ATUIN_DATA_DIR=data atuin config check
            touch -- "$out"
          ''
        )
      ];
    };
}
