{ inputs, ... }:
let
  sharedModule =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        git
      ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.git ];
    };
in
{
  flake.modules.nixos.git = sharedModule;
  flake.modules.darwin.git = sharedModule;

  flake.modules.homeManager.git =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cut = lib.getExe' pkgs.coreutils "cut";
      fzf = lib.getExe config.programs.fzf.package;
      grep = lib.getExe pkgs.gnugrep;
      nvim = lib.getExe config.programs.neovim.finalPackage;
      xargs = lib.getExe' pkgs.findutils "xargs";
    in
    {
      programs.git = {
        enable = true;
        package = null;

        signing = {
          format = "ssh";
          key = lib.mkIf (config.identity != null) config.identity.keys.ssh.signingKeyPath;
          signByDefault = true;
        };

        settings = {
          user = {
            useConfigOnly = true;
          }
          // lib.optionalAttrs (config.identity != null) {
            name = config.identity.fullName;
            inherit (config.identity) email;
          };

          gpg.ssh.allowedSignersFile = "${pkgs.emptyFile}";

          init.defaultBranch = "main";

          core = {
            whitespace = "space-before-tab,-indent-with-non-tab,trailing-space";
          };

          push = {
            default = "current";
            autoSetupRemote = true;
            followtags = true;
          };

          branch.sort = "-committerdate";

          tag.sort = "version:refname";

          pull.ff = "only";

          diff = {
            algorithm = "histogram";
            tool = "nvim_difftool";
            renames = "copies";
            submodule = "log";
            wsErrorHighlight = "all";
          };

          difftool.nvim_difftool.cmd = ''${nvim} -c "lua vim.cmd.packadd('nvim.difftool')" -d "$LOCAL" "$REMOTE"'';

          fetch = {
            prune = true;
            pruneTags = true;
            all = true;
          };

          merge = {
            tool = "nvimmerge";
            log = true;
            conflictStyle = "zdiff3";
          };

          mergetool.nvimmerge = {
            cmd = "${nvim} -d $LOCAL $BASE $REMOTE $MERGED -c '$wincmd w' -c 'wincmd J'";
            keepBackup = false;
            trustexitcode = true;
          };

          commit.verbose = true;

          status.branch = true;

          apply.whitespace = "error";

          grep = {
            linenumber = true;
            patterntype = "perl";
          };

          column = {
            ui = "auto";
            tag = "never";
          };

          format.pretty = "log-full";

          log.date = "iso8601";

          pretty = {
            log-default = "format:%C(auto)%h%C(reset) %C(blue) %ad%C(reset) %C(cyan)(%ar)%C(reset)%C(auto)%(decorate:tag= )%C(reset)%n %C(yellow)●%C(reset) %s %C(brightblack) %aN <%aE>%C(reset)%n%w(0,7,7)%+(trailers:only,unfold)";
            log-full = "format:%C(auto) %h%(decorate:tag= )%C(reset) %C(brightblack)[P: %p]%C(reset)%n%C(bold) Author:%C(reset)    %aN %C(brightblack)<%aE>%C(reset)%n             %C(blue) %ad%C(reset) %C(cyan)(%ar)%C(reset)%n%C(bold) Commit:%C(reset)    %cN %C(brightblack)<%cE>%C(reset)%n             %C(blue) %cd%C(reset) %C(cyan)(%cr)%C(reset)%n%C(bold) Signature:%C(reset) %G?% GK%n%n%w(0,4,4)%C(bold)%s%C(reset)%n%n%-b%n%n%-N%n";
            reflog-default = "format:%C(auto)%h%C(reset) %C(blue) %ad%C(reset) %C(cyan)(%ar)%C(reset)%C(auto)%(decorate:tag= )%C(reset)%n %C(yellow)●%C(reset) %s %C(brightblack) %aN <%aE>%C(reset)%n %C(yellow)○%C(reset) %C(bold yellow)(%C(magenta)%gd%C(bold yellow))%C(reset) %gs %C(brightblack) %gN <%gE>%C(reset)%n%w(0,7,7)%+(trailers:only,unfold)";
            reflog-full = "format:%C(auto) %h%(decorate:tag= )%C(reset) %C(bold yellow)(%C(magenta)%gd%C(bold yellow))%C(reset) %C(brightblack)[P: %p]%C(reset)%n%C(bold) Author:%C(reset)    %aN %C(brightblack)<%aE>%C(reset)%n             %C(blue) %ad%C(reset) %C(cyan)(%ar)%C(reset)%n%C(bold) Commit:%C(reset)    %cN %C(brightblack)<%cE>%C(reset)%n             %C(blue) %cd%C(reset) %C(cyan)(%cr)%C(reset)%n%C(bold) Reflog:%C(reset)    %gN %C(brightblack)<%gE>%C(reset)%n             %gs%n%C(bold) Signature:%C(reset) %G?% GK%n%n%w(0,4,4)%C(bold)%s%C(reset)%n%n%-b%n%n%-N%n";
          };

          color = {
            ui = "auto";

            branch = {
              current = "yellow reverse";
              local = "yellow";
              remote = "green";
            };

            diff = {
              meta = "yellow";
              frag = "magenta";
              old = "red";
              new = "green";
              whitespace = "red reverse";
            };

            status = {
              added = "green";
              changed = "yellow";
              untracked = "red";
            };
          };

          alias = {
            a = "add";
            b = "branch";
            bl = "!git --no-pager branch --verbose --all";
            c = "commit";
            d = "diff --stat=100,100 --patch";
            ds = "diff --stat=100,100 --patch --staged";
            f = "fetch";
            t = "stash";
            tl = "!git --no-pager stash list";
            l = "log --graph --pretty=log-default";
            ld = "log --graph --pretty=log-full";
            la = "log --graph --branches --remotes --tags --pretty=log-default";
            lda = "log --graph --branches --remotes --tags --pretty=log-full";
            prune-merged = "!git branch --merged | ${grep} --invert-match --extended-regexp '^[*+]| (main|master)$' | ${xargs} --no-run-if-empty --max-args=1 git branch --delete";
            r = "reflog --pretty=reflog-default";
            rd = "reflog --pretty=reflog-full";
            s = "status --short";
            sm = "submodule";
            sw = "switch";
            fixup = "!git log -n 50 --pretty=format:'%h %s' --no-merges | ${fzf} | ${cut} -c -7 | ${xargs} -o git commit --fixup";
          };
        };

        ignores = [
          # Operating System Files
          ".DS_Store"
        ];

        # Machine-specific settings that stay out of the repository.
        includes = lib.mkAfter [ { path = "${config.xdg.configHome}/git/local.gitconfig"; } ];
      };

      xdg.configFile."git/local.template.gitconfig".source = ./local.template.gitconfig;

      manualSetup.git = [
        "After adding your SSH key, clone your repositories into `${config.xdg.userDirs.projects}`."
      ];

      home.shellAliases = {
        g = "git";
      }
      // lib.mapAttrs' (
        name: _: lib.nameValuePair "g${name}" "git ${name}"
      ) config.programs.git.settings.alias;
    };
}
