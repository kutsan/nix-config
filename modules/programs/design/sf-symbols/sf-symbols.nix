{
  flake.modules.darwin.sf-symbols =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.sf-symbols ];

      fonts.packages = [ pkgs.local.sf-symbols.fonts ];
    };
}
