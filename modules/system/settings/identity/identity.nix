{
  flake.modules.homeManager.identity =
    { lib, ... }:
    {
      options.identity = lib.mkOption {
        type = lib.types.nullOr (
          lib.types.submodule {
            options = {
              fullName = lib.mkOption {
                type = lib.types.str;
                description = "Full name used for authorship, like commits.";
              };

              email = lib.mkOption {
                type = lib.types.str;
                description = "Email address used for authorship.";
              };

              website = lib.mkOption {
                type = lib.types.str;
                description = "Personal website.";
              };

              keys.ssh.signingKeyPath = lib.mkOption {
                type = lib.types.strMatching "~/.+\\.pub";
                description = "Path to the public half of the SSH key that signs commits and tags.";
              };
            };
          }
        );
        default = null;
        description = "Who the user is, or null if that stays out of the repository.";
      };
    };
}
