{
  flake.modules.homeManager.zsh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      home.shellAliases = {
        # Editors
        e = "$EDITOR";
        ge = lib.mkIf (config.home.sessionVariables ? GUI_EDITOR) "$GUI_EDITOR";

        # File & Directory Operations
        mv = "mv -iv";

        # Listing & Search
        ls = if pkgs.stdenv.hostPlatform.isDarwin then "ls -AFG" else "ls -AF --color=auto";
        la = "ls -lAh";
        grep = "grep --color='auto'";

        # Disk Usage
        du = "du -d 1 --si";
        df = "df -a --si";

        # Disabled Commands
        clear = ''echo "Use \`^L\`." >&2; false'';
      };
    };
}
