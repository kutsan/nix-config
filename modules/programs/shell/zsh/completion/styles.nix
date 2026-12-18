{
  flake.modules.homeManager.zsh = {
    programs.zsh.initContent = "source ${./styles.zsh}";
  };
}
