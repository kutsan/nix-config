let
  sharedModule =
    { lib, pkgs, ... }:
    {
      options.llamaCpp = {
        port = lib.mkOption {
          type = lib.types.port;
          default = 9931;
        };

        models = lib.mkOption {
          type = lib.types.attrsOf (
            lib.types.submodule {
              freeformType = lib.types.attrsOf (
                lib.types.oneOf [
                  lib.types.bool
                  lib.types.int
                  lib.types.str
                ]
              );

              options.model = lib.mkOption { type = lib.types.path; };
            }
          );
          default = { };
        };
      };

      config.llamaCpp.models."sweep-next-edit-1.5b" = {
        model = pkgs.fetchurl {
          url = "https://huggingface.co/sweepai/sweep-next-edit-1.5B/resolve/409016591c6c1a94f545f22328a85a3516118f34/sweep-next-edit-1.5b.q8_0.v2.gguf";
          hash = "sha256-EyHqXl11KeYPl3DGoLOpZfiVQtFs9K5RurJn9qiBUNo=";
        };
        ctx-size = 8192;
        parallel = 2;
        kv-unified = true;
        spec-type = "ngram-simple";
        temp = 0;
      };
    };

  llamaServerSettings =
    { llamaCpp, pkgs }:
    {
      inherit (llamaCpp) port;
      models-preset = toString (
        (pkgs.formats.iniWithGlobalSection { }).generate "llama-cpp-models.ini" {
          globalSection.version = 1;
          sections = llamaCpp.models;
        }
      );
      sleep-idle-seconds = 600;
      no-webui = true;
    };
in
{
  flake.modules.darwin.llama-cpp =
    { lib, pkgs, ... }:
    {
      imports = [ sharedModule ];

      home-manager.sharedModules = [
        (
          { config, osConfig, ... }:
          let
            logPath = "${config.home.homeDirectory}/Library/Logs/llama-cpp.log";
          in
          {
            launchd.agents.llama-cpp = {
              enable = true;

              config = {
                ProgramArguments = [
                  (lib.getExe' pkgs.llama-cpp "llama-server")
                ]
                ++
                  lib.cli.toCommandLine
                    (optionName: {
                      option = "--${optionName}";
                      sep = null;
                      explicitBool = false;
                    })
                    (llamaServerSettings {
                      inherit (osConfig) llamaCpp;
                      inherit pkgs;
                    });
                RunAtLoad = true;
                KeepAlive = true;
                StandardOutPath = logPath;
                StandardErrorPath = logPath;
              };
            };
          }
        )
      ];
    };

  flake.modules.nixos.llama-cpp =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      checkedFlags = map (
        model:

        lib.cli.toCommandLine
          (optionName: {
            option = "--${optionName}";
            sep = null;
            explicitBool = false;
          })
          (
            removeAttrs (config.services.llama-cpp.settings // model) [
              "models-preset"
              "model"
              "load-on-startup"
              "stop-timeout"
            ]
          )
      ) (lib.attrValues config.llamaCpp.models);
    in
    {
      imports = [ sharedModule ];

      services.llama-cpp = {
        enable = true;
        settings = llamaServerSettings {
          inherit (config) llamaCpp;
          inherit pkgs;
        };
      };

      home-manager.sharedModules = [
        {
          home.checks = [
            (pkgs.runCommand "check-llama-cpp-config" { nativeBuildInputs = [ pkgs.llama-cpp ]; } ''
              # `--version` makes llama-server exit once it has parsed the flags before it.
              ${lib.concatMapStrings (flags: ''
                llama-server ${lib.escapeShellArgs flags} --version
              '') checkedFlags}

              touch -- "$out"
            '')
          ];
        }
      ];
    };
}
