{
  flake.modules.homeManager.zsh = {
    programs.zsh.setOptions = [
      "GLOB_DOTS" # Don't require a leading '.' in a filename to be matched explicitly.
      "MAGIC_EQUAL_SUBST" # Unquoted arguments of the form `key=value` have filename expansion performed.
      "MARK_DIRS" # Append a trailing `/` to all directory names resulting from globbing.
      "NO_NOMATCH" # If a pattern has no matches, don't print an error, leave it unchanged.
    ];
  };
}
