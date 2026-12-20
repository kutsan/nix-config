{
  flake.modules.homeManager.zsh =
    { pkgs, ... }:
    {
      programs.zsh.shellAliases = {
        ls = if pkgs.stdenv.hostPlatform.isDarwin then "ls -AFG" else "ls -AF --color=auto";
        la = "ls -lAh";
      };
    };
}
