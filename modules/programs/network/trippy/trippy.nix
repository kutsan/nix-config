{
  flake.modules.homeManager.trippy =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.trippy ];
    };
}
