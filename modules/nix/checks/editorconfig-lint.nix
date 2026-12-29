{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.editorconfig-lint =
        pkgs.runCommand "check-editorconfig-lint" { nativeBuildInputs = [ pkgs.editorconfig-checker ]; }
          ''
            cd -- "${inputs.self}"
            editorconfig-checker
            touch -- "$out"
          '';
    };
}
