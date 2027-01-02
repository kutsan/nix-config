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

      # Completion & Tooling
      blink-cmp
      nvim-lspconfig

      # Git
      codediff-nvim
      gitsigns-nvim

      # Navigation & Buffers
      bufferline-nvim
      flash-nvim
      fzf-lua
      neo-tree-nvim
      quicker-nvim

      # Editing & Text Objects
      mini-pairs
      mini-surround

      # Visual
      indent-blankline-nvim
      mini-hipatterns
      mini-icons
      mini-indentscope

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
    let
      # fzf-lua hands the shell's fzf options to every fzf it starts and has no setting for it.
      fzf = pkgs.symlinkJoin {
        inherit (pkgs.fzf) name meta;
        paths = [ pkgs.fzf ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
        postBuild = ''
          wrapProgram "$out/bin/fzf" --unset FZF_DEFAULT_OPTS --unset FZF_DEFAULT_OPTS_FILE
        '';
      };
    in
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
                shell_path = lib.getExe pkgs.dash;
                fzf_path = lib.getExe fzf;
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

      xdg.configFile.nvim.source = ./config;

      home.activation.neovimCache = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run ${lib.getExe' pkgs.coreutils "rm"} --recursive --force -- ${lib.escapeShellArg "${config.xdg.cacheHome}/nvim"}
        run ${lib.getExe' pkgs.coreutils "mkdir"} --parents -- ${lib.escapeShellArg "${config.xdg.cacheHome}/nvim/luac"}
      '';

      home.checks = [
        (pkgs.runCommand "check-neovim-config"
          {
            nativeBuildInputs = [
              config.programs.neovim.finalPackage
              pkgs.writableTmpDirAsHomeHook
            ];
          }
          ''
            mkdir --parents -- "$HOME/.config" "$HOME/.local/share/nvim/site/pack"
            ln --symbolic -- ${config.xdg.configFile.nvim.source} "$HOME/.config/nvim"
            ln --symbolic -- ${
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

        (pkgs.runCommand "check-neovim-fzf-isolation"
          {
            env = {
              FZF_DEFAULT_OPTS = "--no-such-option";
              FZF_DEFAULT_OPTS_FILE = pkgs.writeText "fzf-default-options" "--no-such-option";
            };
          }
          ''
            printf '%s\n' x | ${lib.getExe fzf} --filter x > /dev/null
            touch -- "$out"
          ''
        )
      ];
    };
}
