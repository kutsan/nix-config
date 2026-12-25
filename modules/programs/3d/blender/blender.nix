{
  flake.modules.darwin.blender =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.local.blender ];
    };
}
