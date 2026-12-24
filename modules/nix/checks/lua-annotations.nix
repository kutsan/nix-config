{ inputs, lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      # Every other rule needs the type definitions that only lua-language-server loads,
      # so this rule alone is raised to an error and only errors are reported.
      emmyluaConfigFile = (pkgs.formats.json { }).generate "emmyrc.json" {
        diagnostics = {
          enables = [ "incomplete-signature-doc" ];
          disable = [ "undefined-global" ];
          severity.incomplete-signature-doc = "error";
        };
      };
    in
    {
      checks.lua-annotations =
        pkgs.runCommand "check-lua-annotations" { nativeBuildInputs = [ pkgs.emmylua-check ]; }
          ''
            ${lib.concatMapStrings
              (luaLanguageServerConfigFile: ''
                emmylua_check --config ${emmyluaConfigFile} --severity error "${dirOf luaLanguageServerConfigFile}"
              '')
              (
                lib.filter (file: baseNameOf file == ".luarc.json") (
                  lib.filesystem.listFilesRecursive "${inputs.self}"
                )
              )
            }
            touch -- "$out"
          '';
    };
}
