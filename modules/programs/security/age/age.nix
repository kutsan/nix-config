{
  flake.modules.homeManager.age =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.age ];
    };
}
