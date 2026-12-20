{
  flake.modules.homeManager.zsh = {
    programs.zsh.initContent = "source ${./scratch.zsh}";
  };
}
