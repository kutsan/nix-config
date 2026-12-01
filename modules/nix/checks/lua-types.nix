{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.lua-types =
        pkgs.runCommand "check-lua-types"
          {
            nativeBuildInputs = with pkgs; [
              lua-language-server
              writableTmpDirAsHomeHook
            ];
            env.VIMRUNTIME = "${pkgs.neovim-unwrapped}/share/nvim/runtime";
          }
          ''
            set -o errexit -o nounset -o pipefail
            shopt -s inherit_errexit nullglob
            IFS=$'\n\t'

            list_projects() {
              find . -type f \( -name .luarc.json -o -name .luarc.jsonc \) -printf '%h\0' \
                | sort --zero-terminated --unique
            }

            cd -- "${inputs.self}"

            while IFS= read -r -d "" project; do
              lua-language-server --check "$project"
            done < <(list_projects)

            touch -- "$out"
          '';
    };
}
