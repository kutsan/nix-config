{ options, ... }:
let
  userType = options.users.type.nestedTypes.elemType;
in
{
  flake.modules.generic.system-constants =
    { lib, ... }:
    {
      options.systemConstants = {
        primaryUser = lib.mkOption {
          type = userType;
          description = "The user who owns the machine, one of `users`.";
        };

        configurationPath = lib.mkOption {
          type = lib.types.path;
          description = "The folder this repository is cloned into, where the system's rebuild command looks for it.";
        };
      };
    };
}
