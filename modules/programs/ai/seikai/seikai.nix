{ inputs, ... }:
{
  flake.modules.homeManager.seikai =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      seikai = inputs.seikai.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      home.packages = [ seikai ];

      sops.secrets.seikai-api-key.sopsFile = "${inputs.self}/secrets/seikai-api-key.yaml";

      xdg.configFile."seikai/config.toml".source = (pkgs.formats.toml { }).generate "seikai-config.toml" {
        provider = {
          base_url = "https://api.anthropic.com/v1";
          api_key_command = [
            "cat"
            config.sops.secrets.seikai-api-key.path
          ];
          model = "claude-haiku-5-5";
        };
      };

      programs.zsh.initContent = ''
        eval "$(${lib.getExe seikai} init zsh)"
      '';

      zsh.keyBindings.viins."?" = "seikai-widget";
    };
}
