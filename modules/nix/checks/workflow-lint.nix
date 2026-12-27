{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.workflow-lint =
        pkgs.runCommand "check-workflow-lint" { nativeBuildInputs = [ pkgs.actionlint ]; }
          ''
            cd -- "${inputs.self}"
            # actionlint only finds its config by itself inside a Git checkout.
            actionlint --config-file .github/actionlint.yaml .github/workflows/*.yaml
            touch -- "$out"
          '';
    };
}
