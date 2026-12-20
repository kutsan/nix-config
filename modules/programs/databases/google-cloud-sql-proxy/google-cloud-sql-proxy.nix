{
  flake.modules.homeManager.google-cloud-sql-proxy =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.google-cloud-sql-proxy ];
    };
}
