{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.lua-lint = pkgs.runCommand "check-lua-lint" { nativeBuildInputs = [ pkgs.selene ]; } ''
        set -o errexit -o nounset -o pipefail
        shopt -s inherit_errexit nullglob
        IFS=$'\n\t'

        list_projects() {
          find . -type f -name selene.toml -printf '%h\0'
        }

        cd -- "${inputs.self}"

        while IFS= read -r -d "" project; do
          (cd -- "$project" && selene .)
        done < <(list_projects)

        touch -- "$out"
      '';
    };
}
