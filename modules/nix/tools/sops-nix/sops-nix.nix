{ inputs, ... }:
{
  flake.modules.homeManager.sops-nix =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      sops.age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";

      systemd.user.services.sops-nix = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        Unit.ConditionPathExists = config.sops.age.keyFile;
      };

      # FIX: Drop once sops-nix waits between unloading and loading the agent.
      # The original unloads and loads the agent without waiting in between, which can fail the activation.
      # https://github.com/Mic92/sops-nix/issues/997
      home.activation.sops-nix = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (
        lib.mkForce (
          lib.hm.dag.entryAfter [ "setupLaunchAgents" ] ''
            run /bin/launchctl kickstart -k "gui/$UID/${config.launchd.agents.sops-nix.config.Label}"
          ''
        )
      );
    };
}
