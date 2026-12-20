{
  flake.modules.homeManager.google-cloud-sdk =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.google-cloud-sdk ];
    };
}
