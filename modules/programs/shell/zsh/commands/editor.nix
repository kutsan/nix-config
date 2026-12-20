{
  flake.modules.homeManager.zsh =
    { config, lib, ... }:
    {
      programs.zsh.shellAliases = {
        e = "$EDITOR";
        ge = lib.mkIf (config.home.sessionVariables ? GUI_EDITOR) "$GUI_EDITOR";
      };
    };
}
