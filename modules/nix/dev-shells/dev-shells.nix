{
  perSystem =
    { config, pkgs, ... }:
    {
      devShells.default = pkgs.mkShellNoCC {
        packages = with pkgs; [
          bash
          catppuccin-whiskers
          nh
          qmk
        ];
        env = config.luaTypeDefinitions;
      };
    };
}
