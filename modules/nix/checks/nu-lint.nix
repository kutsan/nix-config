{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.nu-lint = pkgs.runCommand "check-nu-lint" { nativeBuildInputs = [ pkgs.nu-lint ]; } ''
        cd -- "${inputs.self}"
        nu-lint check --config nu-lint.toml .
        touch -- "$out"
      '';
    };
}
