{
  flake.modules.homeManager.act =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.act ];
    };
}
