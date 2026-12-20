let
  sharedModule =
    { config, ... }:
    let
      inherit (config.systemConstants) primaryUser;
    in
    {
      home-manager.users.${primaryUser.username} = {
        inherit (primaryUser) identity;
      };
    };
in
{
  flake.modules.nixos.primary-user =
    { config, ... }:
    let
      inherit (config.systemConstants.primaryUser) username;
    in
    {
      imports = [ sharedModule ];

      users.users.${username} = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
      };
    };

  flake.modules.darwin.primary-user =
    { config, ... }:
    let
      inherit (config.systemConstants.primaryUser) username;
    in
    {
      imports = [ sharedModule ];

      users.users.${username}.home = "/Users/${username}";

      system.primaryUser = username;
    };
}
