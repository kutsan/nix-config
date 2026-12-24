{ inputs, lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    {
      options.luaTypeDefinitions = lib.mkOption {
        type = lib.types.attrsOf lib.types.path;
        default = { };
        description = ''
          Environment variables naming folders of Lua type definitions,
          for `.luarc.json` files to reference as `$NAME`.
        '';
      };

      config.checks.lua-types =
        pkgs.runCommand "check-lua-types"
          {
            nativeBuildInputs = with pkgs; [
              lua-language-server
              writableTmpDirAsHomeHook
            ];
            env = config.luaTypeDefinitions;
          }
          ''
            ${lib.concatMapStrings
              (luaLanguageServerConfigFile: ''
                lua-language-server --check "${dirOf luaLanguageServerConfigFile}" --checklevel=Hint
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
