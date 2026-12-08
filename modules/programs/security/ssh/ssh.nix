{
  flake.modules.homeManager.ssh = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;

      extraOptionOverrides = {
        UserKnownHostsFile = [
          "~/.ssh/known_hosts"
          "~/.ssh/known_hosts-common"
        ];
        ServerAliveInterval = 15;
        IdentitiesOnly = true;
        AddKeysToAgent = true;
        HashKnownHosts = true;
      };

      includes = [ "config.local.ssh" ];
    };

    home.file.".ssh/known_hosts-common".source = ./known_hosts-common;
  };
}
