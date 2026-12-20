{
  perSystem =
    { lib, pkgs, ... }:
    {
      formatters.nu = {
        command = lib.getExe pkgs.nufmt;
        includes = [ "*.nu" ];
      };
    };
}
