{
  flake.modules.homeManager.zsh = {
    programs.zsh.initContent = "source ${./functions.zsh}";
  };
}
