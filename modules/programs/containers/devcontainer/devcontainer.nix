{
  flake.modules.homeManager.devcontainer =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.devcontainer ];
    };
}
