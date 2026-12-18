{
  flake.modules.homeManager.zsh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.zsh.initContent = lib.mkOrder config.zsh.loadOrder.plugins.autoPair ''
        source ${pkgs.zsh-autopair}/share/zsh/zsh-autopair/autopair.zsh
      '';
    };
}
