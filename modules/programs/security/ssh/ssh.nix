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

  flake.modules.homeManager.personal = {
    programs.ssh.settings.github = {
      User = "git";
      HostName = "github.com";
      IdentityFile = "~/.ssh/keys/github";
    };

    manualSetup.ssh = [
      "Save your GitHub SSH key as `~/.ssh/keys/github` and `~/.ssh/keys/github.pub`."
      "Add the public key to [GitHub](https://github.com/settings/keys) twice, as an authentication key and as a signing key."
    ];
  };

  flake.modules.homeManager.work.manualSetup.ssh = [
    "Add your SSH keys to `~/.ssh/keys` and their hosts to `~/.ssh/config.local.ssh`."
  ];
}
