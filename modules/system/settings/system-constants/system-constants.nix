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
      };
    };
}
