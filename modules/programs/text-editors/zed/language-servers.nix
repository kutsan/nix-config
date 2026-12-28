{
  flake.modules.homeManager.zed =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      javascriptLanguageServers = [
        "typescript-ls"
        "!vtsls"
        "!typescript-language-server"
        "!tailwindcss-language-server"
        "..."
      ];

      # Zed cannot filter diagnostics, so every EmmyLua rule except
      # `incomplete-signature-doc` is disabled by name.
      emmyluaOtherRules = [
        "access-invisible"
        "annotation-usage-error"
        "assign-type-mismatch"
        "attribute-missing-parameter"
        "attribute-param-type-mismatch"
        "attribute-redundant-parameter"
        "await-in-sync"
        "call-non-callable"
        "cast-type-mismatch"
        "circle-doc-class"
        "code-style-check"
        "deprecated"
        "discard-returns"
        "doc-syntax-error"
        "duplicate-doc-field"
        "duplicate-index"
        "duplicate-require"
        "duplicate-set-field"
        "duplicate-type"
        "enum-value-mismatch"
        "generic-constraint-mismatch"
        "global-in-non-module"
        "inconsistent-type-access-modifier"
        "inject-field"
        "invert-if"
        "iter-variable-reassign"
        "local-const-reassign"
        "missing-fields"
        "missing-global-doc"
        "missing-parameter"
        "missing-return"
        "missing-return-value"
        "missing-type-argument"
        "need-check-nil"
        "non-literal-expressions-in-assert"
        "param-type-mismatch"
        "preferred-local-alias"
        "read-only"
        "redefined-label"
        "redefined-local"
        "redundant-parameter"
        "redundant-return-value"
        "require-module-not-visible"
        "return-type-mismatch"
        "syntax-error"
        "type-not-found"
        "unbalanced-assignments"
        "undefined-doc-param"
        "undefined-field"
        "undefined-global"
        "unknown-doc-tag"
        "unnecessary-assert"
        "unnecessary-if"
        "unreachable-code"
        "unresolved-require"
        "unused"
      ];
    in
    {
      programs.zed-editor.userSettings = {
        node.path = lib.getExe pkgs.nodejs;

        # The EmmyLua extension also claims `.lua` files, for a language of its own.
        file_types.Lua = [ "lua" ];

        languages = {
          JavaScript.language_servers = javascriptLanguageServers;
          TypeScript.language_servers = javascriptLanguageServers;
          TSX.language_servers = javascriptLanguageServers;
          CSS.language_servers = [
            "!tailwindcss-language-server"
            "..."
          ];
          HTML.language_servers = [
            "!tailwindcss-language-server"
            "..."
          ];
          Dockerfile.language_servers = [
            "!dockerfile-language-server"
            "..."
          ];
          Lua.language_servers = [
            "lua-language-server"
            "emmylua"
            "..."
          ];
          Python.language_servers = [
            "ty"
            "ruff"
            "!basedpyright"
            "!pyrefly"
            "!pyright"
            "!pylsp"
            "..."
          ];
          Nix.language_servers = [
            "nixd"
            "!nil"
            "..."
          ];
        };

        lsp = {
          # JavaScript, TypeScript, CSS, HTML, JSON
          typescript-ls.binary = {
            path = lib.getExe pkgs.typescript;
            arguments = [
              "--lsp"
              "--stdio"
            ];
          };
          eslint.binary = {
            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-eslint-language-server";
            arguments = [ "--stdio" ];
          };
          vscode-html-language-server.binary = {
            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-html-language-server";
            arguments = [ "--stdio" ];
          };
          vscode-css-language-server.binary = {
            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-css-language-server";
            arguments = [ "--stdio" ];
          };
          stylelint-lsp.binary = {
            path = lib.getExe pkgs.local.stylelint-language-server;
            arguments = [ "--stdio" ];
          };
          json-language-server.binary = {
            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-json-language-server";
            arguments = [ "--stdio" ];
          };
          package-version-server.binary.path = lib.getExe pkgs.package-version-server;

          # Shell
          bash-language-server.binary = {
            path = lib.getExe pkgs.bash-language-server;
            arguments = [ "start" ];
          };

          # Nushell
          nu.binary = {
            path = lib.getExe pkgs.local.nushell;
            arguments = [ "--lsp" ];
            # macOS starts apps without XDG variables, and Nushell then looks for its config elsewhere.
            env.XDG_CONFIG_HOME = config.xdg.configHome;
          };
          nu-lint.binary = {
            path = lib.getExe pkgs.nu-lint;
            arguments = [ "lsp" ];
          };

          # Lua
          lua-language-server.binary.path = lib.getExe pkgs.lua-language-server;
          emmylua = {
            binary.path = lib.getExe pkgs.emmylua-ls;
            # lua-language-server provides these features.
            settings.emmylua = {
              diagnostics = {
                enables = [ "incomplete-signature-doc" ];
                disable = emmyluaOtherRules;
              };
              codeLens.enable = false;
              completion.enable = false;
              documentColor.enable = false;
              hint.enable = false;
              hover.enable = false;
              inlineValues.enable = false;
              references.enable = false;
              semanticTokens.enable = false;
            };
          };

          # Python
          ty.binary = {
            path = lib.getExe pkgs.ty;
            arguments = [ "server" ];
          };
          ruff.binary = {
            path = lib.getExe pkgs.ruff;
            arguments = [ "server" ];
          };

          # C, C++
          clangd.binary.path = lib.getExe' pkgs.llvmPackages_latest.clang-tools "clangd";

          # Go
          gopls.binary = {
            path = lib.getExe pkgs.gopls;
            arguments = [ "-mode=stdio" ];
          };

          # Rust
          rust-analyzer.binary.path = lib.getExe pkgs.rust-analyzer;

          # YAML
          yaml-language-server.binary = {
            path = lib.getExe pkgs.yaml-language-server;
            arguments = [ "--stdio" ];
          };

          # TOML
          tombi.binary = {
            path = lib.getExe pkgs.tombi;
            arguments = [ "lsp" ];
          };

          # Markdown
          markdown-oxide.binary.path = lib.getExe pkgs.markdown-oxide;
          rumdl.binary = {
            path = lib.getExe pkgs.rumdl;
            arguments = [ "server" ];
          };

          # Typst
          tinymist.binary = {
            path = lib.getExe pkgs.tinymist;
            arguments = [ "lsp" ];
          };

          # Docker
          docker-language-server.binary = {
            path = lib.getExe pkgs.docker-language-server;
            arguments = [
              "start"
              "--stdio"
            ];
          };

          # Terraform
          terraform-ls.binary = {
            path = lib.getExe pkgs.terraform-ls;
            arguments = [ "serve" ];
          };

          # GitHub Actions
          gh-actions-language-server.binary = {
            path = lib.getExe pkgs.actions-languageserver;
            arguments = [ "--stdio" ];
          };

          # Nix
          nixd.binary.path = lib.getExe pkgs.nixd;

          # Prose
          typos = {
            binary.path = lib.getExe pkgs.typos-lsp;
            initialization_options.diagnosticSeverity = "Hint";
          };
          harper-ls = {
            binary = {
              path = lib.getExe pkgs.harper;
              arguments = [ "--stdio" ];
            };
            settings.harper-ls.isolateEnglish = true;
          };
        };
      };
    };
}
