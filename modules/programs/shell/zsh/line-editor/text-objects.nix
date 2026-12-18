{
  flake.modules.homeManager.zsh =
    { lib, ... }:
    let
      # Binds `a` and `i` followed by each character, like `a(` and `i(`.
      textObjects =
        lib.concatMapAttrs
          (
            widget: characters:
            lib.genAttrs (lib.concatMap (character: [
              "a${character}"
              "i${character}"
            ]) characters) (_: widget)
          )
          {
            select-quoted = [
              "'"
              "\""
              "`"
            ];

            select-bracketed = [
              "("
              ")"
              "["
              "]"
              "{"
              "}"
              "<"
              ">"
              "b"
              "B"
            ];
          };
    in
    {
      programs.zsh.initContent = ''
        autoload -Uz select-bracketed select-quoted
        zle -N select-bracketed
        zle -N select-quoted
      '';

      zsh.keyBindings = {
        # Visual Mode
        visual = textObjects;

        # Operator Mode
        viopp = textObjects;
      };
    };
}
