{
  flake.modules.homeManager.dive =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.dive ];
    };
}
