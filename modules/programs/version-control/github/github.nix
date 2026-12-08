{ inputs, ... }:
let
  sharedModule =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        gh
      ];

      home-manager.sharedModules = [ inputs.self.modules.homeManager.github ];
    };
in
{
  flake.modules.nixos.github = sharedModule;
  flake.modules.darwin.github = sharedModule;

  flake.modules.homeManager.github = {
    programs.ssh.settings.github = {
      User = "git";
      HostName = "github.com";
      IdentityFile = "~/.ssh/keys/github";
    };

    manualSetup.github = [
      "Save your GitHub SSH key as `~/.ssh/keys/github` and `~/.ssh/keys/github.pub`."
      "Add the public key to [GitHub](https://github.com/settings/keys) twice, as an authentication key and as a signing key."
      "Run `gh auth login`."
      "After adding your SSH key, run `git remote set-url origin github:<username>/<repository-name>` in the configuration folder."
    ];
  };
}
