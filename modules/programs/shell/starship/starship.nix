{
  flake.modules.homeManager.starship = {
    programs.starship = {
      enable = true;

      # Zsh has its own prompt.
      enableZshIntegration = false;

      presets = [ "pure-preset" ];

      validateFiles.config = true;

      settings = {
        format = "($username$hostname )$directory$git_branch$git_commit$git_state$git_status$cmd_duration$line_break$python$mise$nix_shell$character";

        character.success_symbol = "[❯](bright-white)";

        username = {
          format = "[$user]($style)";
          style_user = "bright-black";
        };

        hostname = {
          format = "[@$hostname]($style)";
          style = "bright-black";
        };

        directory = {
          truncation_length = 0;
          truncate_to_repo = false;
        };

        git_branch.only_attached = true;

        git_commit = {
          format = "[$hash$tag]($style)";
          style = "bright-black";
          tag_disabled = false;
          tag_symbol = " ";
        };

        git_status.format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](218) ($ahead_behind$stashed )]($style)";

        nix_shell = {
          format = "([$name]($style) )";
          style = "bright-black";
        };
      };
    };
  };
}
