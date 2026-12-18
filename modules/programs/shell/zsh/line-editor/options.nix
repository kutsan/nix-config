{
  flake.modules.homeManager.zsh = {
    programs.zsh = {
      localVariables = {
        zle_highlight = [ "region:bg=black" ]; # Highlight the background of the text when selecting.
        WORDCHARS = "*?_-.[]~=&;!#$%^(){}<>"; # List of characters considered part of a word.
      };

      setOptions = [
        "COMBINING_CHARS" # Handle combining characters correctly (macOS NFD Unicode).
        "NO_BEEP" # Don't beep on errors.
      ];
    };
  };
}
