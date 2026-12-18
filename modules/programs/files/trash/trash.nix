{
  flake.modules.homeManager.trash =
    { lib, pkgs, ... }:
    {
      # macOS comes with its own `trash` command.
      home.packages = lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.trash-cli;

      home.shellAliases.rm = "trash";
    };
}
