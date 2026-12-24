{
  flake.modules.homeManager.ssh =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      options.ssh.knownHosts = lib.mkOption {
        type = lib.types.lines;
        default = "";
        description = "Host keys that every machine trusts, as `known_hosts` lines.";
      };

      config = {
        programs.ssh = {
          enable = true;
          enableDefaultConfig = false;

          extraOptionOverrides = {
            UserKnownHostsFile = [
              "~/.ssh/known_hosts"
              "~/.ssh/known_hosts_pinned"
            ];
            ServerAliveInterval = 15;
            IdentitiesOnly = true;
            AddKeysToAgent = true;
            HashKnownHosts = true;
          };

          includes = [ "config.local.ssh" ];
        };

        home.file.".ssh/known_hosts_pinned".text = config.ssh.knownHosts;

        home.checks = [
          # `-G` prints the parsed config without connecting, and takes any host name.
          (pkgs.runCommand "check-ssh-config" { nativeBuildInputs = [ pkgs.openssh ]; } ''
            ssh -G -F ${config.home.file.".ssh/config".source} localhost > /dev/null
            touch -- "$out"
          '')
        ];
      };
    };
}
