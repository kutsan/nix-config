{
  flake.modules.homeManager.zsh = {
    programs.zsh.shellAliases = {
      du = "du -d 1 --si";
      df = "df -a --si";
    };
  };
}
