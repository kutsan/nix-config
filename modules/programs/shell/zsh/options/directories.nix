{
  flake.modules.homeManager.zsh = {
    programs.zsh = {
      localVariables = {
        DIRSTACKSIZE = 9; # The maximum size of the directory stack for `pushd` and `popd`.
      };

      setOptions = [
        "AUTO_PUSHD" # Make cd push the old directory onto the directory stack.
        "PUSHD_IGNORE_DUPS" # Don't push multiple copies of the same directory onto the stack.
        "PUSHD_MINUS" # Exchanges the meanings of `+` and `-` for pushd.
      ];
    };
  };
}
