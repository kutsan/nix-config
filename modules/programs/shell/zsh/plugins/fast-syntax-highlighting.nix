{
  flake.modules.homeManager.zsh =
    { config, lib, ... }:
    {
      programs.zsh = {
        fastSyntaxHighlighting.enable = true;

        initContent = lib.mkOrder config.zsh.loadOrder.plugins.fastSyntaxHighlighting "source ${./fast-syntax-highlighting.zsh}";
      };
    };
}
