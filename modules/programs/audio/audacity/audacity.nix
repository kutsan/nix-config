{
  flake.modules.darwin.audacity =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.audacity ];
    };
}
