{
  flake.modules.darwin.orcaslicer =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.orcaslicer ];
    };
}
