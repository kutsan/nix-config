{
  flake.modules.homeManager.zk =
    { lib, pkgs, ... }:
    {
      programs.zk.enable = true;

      home.sessionVariables.ZK_SHELL = lib.getExe pkgs.dash;
    };
}
