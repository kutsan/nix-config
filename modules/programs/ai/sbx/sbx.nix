{ inputs, ... }:
let
  sharedModule =
    { lib, pkgs, ... }:
    {
      environment.systemPackages = [
        (pkgs.docker-sbx.overrideAttrs (
          lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
            # The version check runs Sbx.app inside $out, which makes macOS lock the bundle
            # (App Management), after which Nix can't register the path.
            doInstallCheck = false;
          }
        ))
      ];

      nixpkgs.config.allowUnfreePackages = [ "docker-sbx" ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.sbx ];
    };
in
{
  flake.modules.nixos.sbx = sharedModule;
  flake.modules.darwin.sbx = sharedModule;

  flake.modules.homeManager.sbx =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      mkKitDirectory =
        kitName:
        { descriptor, files }:
        let
          kitFiles = files // {
            "${kitName}.yaml" = pkgs.writeText "${kitName}.yaml" ''
              # syntax=docker/sandbox-kit:3
              ${builtins.toJSON (
                {
                  schemaVersion = toString 3;
                  kind = "mixin";
                }
                // descriptor
              )}
            '';
          };

          linkedKitFiles = pkgs.linkFarm "sbx-kit-${kitName}-links" (
            lib.mapAttrs' (filePath: lib.nameValuePair "${kitName}/${filePath}") kitFiles
          );
        in
        # Docker's kit builder can't follow links into the Nix store.
        pkgs.runCommand "sbx-kit-${kitName}" { } ''
          cp --recursive --dereference -- ${linkedKitFiles} "$out"
        '';

      environmentFile = (pkgs.formats.yaml { }).generate "sbxenv.yaml" {
        schemaVersion = toString 1;

        args.agent = {
          required = true;
          enum = [
            "claude"
            "codex"
          ];
        };

        agent = "\${{ env.args.agent }}";
        workspace = "\${{ env.projectDir }}";

        kits = [
          "docker.io/sbx/git-identity:1.0.0@sha256:3f8eff6e6c9129c9a491abecfd828896d167e5572e9abd3521d54ad381685b3a"
          "docker.io/sbx/git-ssh-sign:1.0.4@sha256:4525b226a253a07a230823d6ae627488d0a2d1e9c6170f57821572bf788e701c"
          "docker.io/sbx/neovim:0.12.5@sha256:07c7fe45073774d270e88abb8a9b14492876ac7d526d04c5eec19a1e7c192a1a"
          "docker.io/sbx/claude-acp:0.119.0@sha256:c165fb0a803d489def184b80824a308cf29bd568c1e29b8a01fa35b7c6b3d985"
        ]
        ++ lib.mapAttrsToList (kitName: kit: "${mkKitDirectory kitName kit}/${kitName}") config.sbx.kits;

        secrets.github = {
          command = "cat ${lib.escapeShellArg config.sops.secrets.sbx-github-token.path}";
          noVerify = true;
        };
      };

      settings = {
        "clipboard.imagePaste" = true;
        "telemetry.disabled" = true;
      };
    in
    {
      options.sbx.kits = lib.mkOption {
        type = lib.types.attrsOf (
          lib.types.submodule {
            options = {
              descriptor = lib.mkOption {
                type = lib.types.raw;
              };

              files = lib.mkOption {
                type = lib.types.attrsOf lib.types.path;
                default = { };
              };
            };
          }
        );
        default = { };
      };

      config = {
        sops.secrets.sbx-github-token.sopsFile = "${inputs.self}/secrets/sbx-github-token.yaml";

        home.activation.sbxSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] (
          lib.hm.generators.mkImpureConfigMerger {
            inherit pkgs;
            format = "json";
            empty = "{}";
            jqOperation = "$dynamic * $static";
            path =
              if pkgs.stdenv.hostPlatform.isDarwin then
                "${config.home.homeDirectory}/Library/Application Support/com.docker.sandboxes/sandboxes/settings.json"
              else
                "${config.xdg.configHome}/sandboxes/sandboxes/settings.json";
            staticSettings = (pkgs.formats.json { }).generate "sbx-settings.json" settings;
          }
        );

        home.file.".sbxenv.yaml".source = environmentFile;
      };
    };
}
