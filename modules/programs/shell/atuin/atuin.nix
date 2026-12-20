{ inputs, ... }:
{
  flake.modules.homeManager.atuin =
    { config, ... }:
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

          # Search & Filter
          workspaces = true;
          filter_mode_shell_up_key_binding = "session";

          # Behavior
          enter_accept = false;
          keymap_mode = "vim-insert";

          # AI
          ai.enabled = false;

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
    };
}
