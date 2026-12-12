{ inputs, ... }:
let
  sharedModule =
    { config, ... }:
    {
      environment.systemPackages = [
        config.home-manager.users.${config.systemConstants.primaryUser.username}.programs.neovim.finalPackage
      ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.neovim ];
    };
in
{
  perSystem =
    { pkgs, ... }:
    {
      luaTypeDefinitions.VIMRUNTIME = "${pkgs.neovim-unwrapped}/share/nvim/runtime";
    };

  flake.modules.nixos.neovim = sharedModule;
  flake.modules.darwin.neovim = sharedModule;

  flake.modules.homeManager.neovim =
    {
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

        initLua = ''
          package.preload.poisonbloom = function()
            return dofile("${inputs.poisonbloom.lib.themes.nvim}")
          end
        '';

        plugins = with pkgs.vimPlugins; [
          (pkgs.writeTextFile {
            name = "nvim-nix-values";
            destination = "/lua/user/nix/values.lua";
            text = "return ${
              lib.generators.toLua { } {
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

          # Colorschemes
          pkgs.local.catppuccin-nvim

          # Treesitter
          nvim-treesitter.withAllGrammars
          nvim-treesitter-context
          nvim-treesitter-textobjects
          nvim-ts-autotag

          # Completion & Tooling
          blink-cmp
          conform-nvim
          lazydev-nvim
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

        extraPackages = with pkgs; [
          # Plugin Dependencies
          curl
          fd
          git
          local.codediff-watcher
          ripgrep

          # JavaScript, TypeScript, CSS, HTML, JSON
          local.cssmodules-language-server
          local.stylelint-language-server
          oxfmt
          oxlint
          prettierd
          typescript
          vscode-langservers-extracted

          # Shell
          bash-language-server
          shellcheck
          shfmt

          # Lua
          local.lua-3p-language-servers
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
          local.gh-actions-language-server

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
    };
}
