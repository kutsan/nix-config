{
  flake.modules.homeManager.zsh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.zsh.completionInit = "source ${./compinit.zsh}";

      home.activation.zshCache = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run ${lib.getExe' pkgs.coreutils "rm"} --recursive --force -- ${lib.escapeShellArg "${config.xdg.cacheHome}/zsh"}
      '';
    };
}
