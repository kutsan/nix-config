{ inputs, lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks.lua-lint = pkgs.runCommand "check-lua-lint" { nativeBuildInputs = [ pkgs.selene ]; } ''
        ${lib.concatMapStrings
          (seleneConfigFile: ''
            (cd -- "${dirOf seleneConfigFile}" && selene .)
          '')
          (
            lib.filter (file: baseNameOf file == "selene.toml") (
              lib.filesystem.listFilesRecursive "${inputs.self}"
            )
          )
        }
        touch -- "$out"
      '';
    };
}
