{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.markdown-lint =
        pkgs.runCommand "check-markdown-lint" { nativeBuildInputs = [ pkgs.rumdl ]; }
          ''
            cd -- "${inputs.self}"
            rumdl check --no-cache --deny-config-warnings .
            touch -- "$out"
          '';
    };
}
