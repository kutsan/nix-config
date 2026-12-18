{
  flake.modules.homeManager.zsh = {
    programs.zsh.setOptions = [
      "NO_CLOBBER" # Don't allow `>` redirection to override existing files. Use `>!` instead.
      "NO_FLOW_CONTROL" # Disable flow control characters `^S` and `^Q`.
      "INTERACTIVE_COMMENTS" # Allow comments even in interactive shells.
    ];
  };
}
