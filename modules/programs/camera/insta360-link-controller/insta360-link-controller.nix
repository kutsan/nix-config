{
  flake.modules.darwin.insta360-link-controller =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.insta360-link-controller ];
    };
}
