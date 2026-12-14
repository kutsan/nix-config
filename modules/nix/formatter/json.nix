{
  perSystem =
    { lib, pkgs, ... }:
    {
      formatters.json = {
        command = lib.getExe pkgs.oxfmt;
        options = [ "--no-error-on-unmatched-pattern" ];
        includes = [
          "*.json"
          "*.jsonc"
        ];
      };
    };
}
