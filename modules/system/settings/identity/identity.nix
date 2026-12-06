{ lib, ... }:
let
  identityType = lib.types.submodule {
    options = {
      fullName = lib.mkOption {
        type = lib.types.str;
        description = "Full name used for authorship, like commits.";
      };

      email = lib.mkOption {
        type = lib.types.str;
        description = "Email address used for authorship.";
      };

      keys.ssh.signingKeyPath = lib.mkOption {
        type = lib.types.strMatching "~/.+\\.pub";
        description = "Path to the public half of the SSH key that signs commits and tags.";
      };
    };
  };

  identityOption = lib.mkOption {
    type = lib.types.nullOr identityType;
    default = null;
    description = "Who the user is, or null if that stays out of the repository.";
  };
in
{
  options.users = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule {
        options = {
          username = lib.mkOption {
            type = lib.types.str;
            description = "Account name, as `id -un` prints it.";
          };

          identity = identityOption;
        };
      }
    );
    default = { };
    description = "Users a host can pick as its `systemConstants.primaryUser`, by name.";
  };

  config.flake.modules.homeManager.identity.options.identity = identityOption;
}
