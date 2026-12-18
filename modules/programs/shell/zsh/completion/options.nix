{
  flake.modules.homeManager.zsh = {
    programs.zsh.setOptions = [
      "COMPLETE_IN_WORD" # Attempt to start completion from both ends of a word.
    ];
  };
}
