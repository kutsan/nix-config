{
  flake.modules.homeManager.fzf =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      colors = {
        fg = -1;
        bg = -1;
        hl = 4;
        "fg+" = 7;
        "bg+" = 0;
        gutter = 0;
        "hl+" = 4;
        info = 8;
        border = 8;
        prompt = 4;
        pointer = 3;
        marker = 3;
        spinner = 8;
        header = 6;
      };

      colorOption =
        "--color=dark,"
        + lib.concatStringsSep "," (lib.mapAttrsToList (name: value: "${name}:${toString value}") colors);
    in
    {
      programs.fzf = {
        enable = true;

        defaultCommand = "${lib.getExe pkgs.fd} --no-ignore";
        defaultOptions = [
          colorOption
          "--no-multi"
          "--no-mouse"
          "--height=40%"
          "--margin=1,3"
          "--layout=reverse"
          "--info=inline"
          "--no-separator"
          "--no-bold"
          "--bind=ctrl-f:half-page-down"
          "--bind=ctrl-b:half-page-up"
          "--bind=ctrl-j:ignore"
          "--bind=ctrl-k:ignore"
          "--with-shell='${lib.getExe pkgs.dash} -c'"
        ];
      };

      home.sessionVariables.FZF_DEFAULT_COLORS = colorOption;

      home.checks = [
        (pkgs.runCommand "check-fzf-config"
          {
            nativeBuildInputs = [ config.programs.fzf.package ];
            env.FZF_DEFAULT_OPTS = config.home.sessionVariables.FZF_DEFAULT_OPTS;
          }
          ''
            printf '%s\n' x | fzf --filter x > /dev/null
            touch -- "$out"
          ''
        )
      ];
    };
}
