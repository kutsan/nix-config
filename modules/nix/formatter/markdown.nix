{
  perSystem =
    { lib, pkgs, ... }:
    {
      formatters.markdown = {
        command = lib.getExe pkgs.oxfmt;
        options = [ "--no-error-on-unmatched-pattern" ];
        includes = [ "*.md" ];
      };
    };
}
