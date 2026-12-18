{
  flake.modules.homeManager.zsh = {
    programs.zsh.loginExtra = "source ${./zcompile.zsh}";
  };
}
