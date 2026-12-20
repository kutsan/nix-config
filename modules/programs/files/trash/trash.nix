{
  flake.modules.homeManager.trash =
    { lib, pkgs, ... }:
    {
      # macOS comes with its own `trash` command.
      home.packages = lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.trash-cli;

      programs.zsh.shellAliases.rm = "trash";
      programs.nushell.shellAliases.rm = "rm --trash";
    };
}
