{
  flake.modules.homeManager.ls-colors =
    { lib, ... }:
    {
      home.sessionVariables.LS_COLORS = lib.fileContents ./ls-colors;

      # Match dircolors with completion schema.
      programs.zsh.initContent = ''
        zstyle ':completion:*' list-colors ''${(s#:#)LS_COLORS}
      '';
    };
}
