{
  flake.modules.homeManager.zsh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.zsh.initContent = lib.mkOrder config.zsh.loadOrder.plugins.fzfTab ''
        source ${./fzf-tab.zsh}
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      '';
    };
}
