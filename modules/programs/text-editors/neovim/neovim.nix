{ inputs, ... }:
let
  neovimPlugins =
    pkgs: with pkgs.vimPlugins; [
      # Colorschemes
      pkgs.local.catppuccin-nvim
      inputs.poisonbloom.packages.${pkgs.stdenv.hostPlatform.system}.nvim

      # Treesitter
      nvim-treesitter.withAllGrammars
      nvim-treesitter-context
      nvim-treesitter-textobjects
      nvim-ts-autotag

      # Completion & Tooling
      blink-cmp
      conform-nvim
      nvim-lspconfig
      SchemaStore-nvim

      # Git
      codediff-nvim
      gitsigns-nvim

      # Navigation & Buffers
      bufferline-nvim
      flash-nvim
      neo-tree-nvim
      scope-nvim

      # Search & Replace
      grug-far-nvim

      # Editing & Text Objects
      mini-pairs
      mini-surround

      # Visual
      indent-blankline-nvim
      mini-icons
      mini-indentscope
      nvim-highlight-colors
      render-markdown-nvim
      snacks-nvim
      tiny-cmdline-nvim

      # AI
      pkgs.local.cursortab-nvim
    ];
in
{
  perSystem =
    { config, pkgs, ... }:
    {
      luaTypeDefinitions = {
        NEOVIM_RUNTIME_FILES = "${pkgs.neovim-unwrapped}/share/nvim/runtime";
        NEOVIM_PLUGINS = pkgs.symlinkJoin {
          name = "neovim-plugins-lua";
          paths = map (plugin: "${plugin.src}/lua") (neovimPlugins (pkgs // { local = config.packages; }));
        };
      };
    };

  flake.modules.homeManager.neovim =
    {
      config,
      lib,
      osConfig,
      pkgs,
      ...
    }:
    {
      home.sessionVariables.MANPAGER = "nvim +Man!";

      programs.neovim = {
        enable = true;
        defaultEditor = true;

        # Loads Home Manager's own init code through the wrapper, since `init.lua` comes from the
        # config folder below.
        sideloadInitLua = true;

        plugins = [
          (pkgs.writeTextFile {
            name = "nvim-nix-values";
            destination = "/lua/user/nix/values.lua";
            text = "return ${
              lib.generators.toLua { } {
                shell = lib.getExe pkgs.dash;
                edit_prediction_model = {
                  name =
                    let
                      llamaCppModelName = "sweep-next-edit-1.5b";
                    in
                    lib.throwIfNot (
                      osConfig.llamaCpp.models ? ${llamaCppModelName}
                    ) "llamaCpp.models has no model named ${llamaCppModelName}." llamaCppModelName;
                  url = "http://127.0.0.1:${toString osConfig.llamaCpp.port}";
                  prompt_format = "sweep";
                };
              }
            }\n";
          })
        ]
        ++ neovimPlugins pkgs;

        extraPackages = with pkgs; [
          # Plugin Dependencies
          codediff-watcher
          curl
          fd
          git
          ripgrep

          # JavaScript, TypeScript, CSS, HTML, JSON
          local.cssmodules-language-server
          local.stylelint-language-server
          oxfmt
          oxlint
          typescript
          vscode-langservers-extracted

          # Shell
          bash-language-server
          shellcheck
          shfmt

          # Nushell
          nu-lint
          nufmt

          # Lua
          local.lua-3p-language-servers
          emmylua-ls
          lua-language-server
          selene
          stylua

          # Python
          ruff
          ty

          # YAML
          yaml-language-server

          # TOML
          tombi

          # Markdown
          markdown-oxide
          rumdl

          # Typst
          tinymist
          typstyle

          # Docker
          docker-compose-language-service
          docker-language-server

          # Terraform
          terraform-ls

          # GitHub Actions
          actions-languageserver

          # Vim Script
          vim-language-server

          # Nix
          nixd
          nixfmt

          # Prose
          harper
          typos-lsp
        ];
      };

      xdg.configFile.nvim.source = lib.fileset.toSource {
        root = ./config;
        fileset = lib.fileset.fileFilter (file: !lib.hasPrefix "." file.name) ./config;
      };

      home.checks = [
        (pkgs.runCommand "check-neovim-config"
          {
            nativeBuildInputs = [
              config.programs.neovim.finalPackage
              pkgs.writableTmpDirAsHomeHook
            ];
          }
          ''
            mkdir --parents "$HOME/.config" "$HOME/.local/share/nvim/site/pack"
            ln --symbolic ${config.xdg.configFile.nvim.source} "$HOME/.config/nvim"
            ln --symbolic ${
              config.xdg.dataFile."nvim/site/pack/hm".source
            } "$HOME/.local/share/nvim/site/pack/hm"

            # Neovim exits 0 after a startup error unless it is told to check for one.
            nvim --headless -c 'lua
              if vim.v.errmsg ~= "" then
                io.stderr:write(vim.v.errmsg .. "\n")
                os.exit(1)
              end

              os.exit(0)
            '
            touch -- "$out"
          ''
        )
      ];
    };
}
