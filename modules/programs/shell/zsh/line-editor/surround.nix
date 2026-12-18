{
  flake.modules.homeManager.zsh = {
    programs.zsh.initContent = ''
      autoload -Uz surround
      zle -N add-surround surround
      zle -N delete-surround surround
      zle -N change-surround surround
    '';

    zsh.keyBindings = {
      vicmd = {
        sr = "change-surround";
        sd = "delete-surround";
        sa = "add-surround";
      };

      visual.sa = "add-surround";
    };
  };
}
