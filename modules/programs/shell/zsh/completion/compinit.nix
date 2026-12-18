{
  flake.modules.homeManager.zsh = {
    programs.zsh.completionInit = "source ${./compinit.zsh}";
  };
}
