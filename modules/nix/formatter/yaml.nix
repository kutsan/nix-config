{
  perSystem =
    { lib, pkgs, ... }:
    {
      formatters.yaml = {
        command = lib.getExe pkgs.oxfmt;
        options = [ "--no-error-on-unmatched-pattern" ];
        includes = [
          "*.yaml"
          "*.yml"
        ];
      };
    };
}
