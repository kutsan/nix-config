{
  perSystem =
    { lib, pkgs, ... }:
    {
      formatters.lua = {
        command = lib.getExe pkgs.stylua;
        includes = [ "*.lua" ];
      };
    };
}
