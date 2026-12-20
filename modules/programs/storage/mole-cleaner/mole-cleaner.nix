{
  flake.modules.homeManager.mole-cleaner =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.mole-cleaner ];
    };
}
