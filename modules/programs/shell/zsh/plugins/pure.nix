{
  flake.modules.homeManager.zsh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.zsh.initContent = lib.mkOrder config.zsh.loadOrder.plugins.pure ''
        source ${./pure.zsh}
        source ${pkgs.pure-prompt}/share/zsh/site-functions/async
        source ${pkgs.pure-prompt}/share/zsh/site-functions/prompt_pure_setup
      '';
    };
}
