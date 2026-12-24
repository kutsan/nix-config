{
  flake.modules.homeManager.mise =
    { lib, ... }:
    {
      programs.mise.enable = true;

      # FIX: Remove once nixpkgs has mise 2026.12.16 or newer.
      # Older versions pass `from csv` a flag that Nushell 0.118 deprecates, which warns in
      # every new shell. The flag goes once home-manager has saved the script.
      # https://github.com/jdx/mise/issues/17257
      programs.nushell.extraEnv = lib.mkAfter ''
        do {
          let activation = $nu.cache-dir | path join home-manager-mise $"mise-($nu.pid).nu"
          open --raw $activation | str replace " --no-infer" "" | save --force $activation
        }
      '';

      programs.starship.settings.mise = {
        disabled = false;
        format = "[$symbol]($style)";
        style = "bright-black";
      };
    };
}
