{
  flake.modules.homeManager.exiftool =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.exiftool ];
    };
}
