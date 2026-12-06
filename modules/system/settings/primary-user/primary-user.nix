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
    { config, pkgs, ... }:
    let
      inherit (config.systemConstants.primaryUser) username;
    in
    {
      imports = [ sharedModule ];

      users.users.${username} = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        shell = pkgs.zsh;
      };
    };

  flake.modules.darwin.primary-user =
    { config, lib, ... }:
    let
      inherit (config.systemConstants.primaryUser) username;
      userRecordPath = "/Users/${username}";
      loginShell = "/run/current-system/sw/bin/zsh";
    in
    {
      imports = [ sharedModule ];

      users.users.${username}.home = "/Users/${username}";

      system.primaryUser = username;

      system.activationScripts.postActivation.text = ''
        if [[ "$(/usr/bin/dscl . -read ${lib.escapeShellArg userRecordPath} UserShell)" != ${lib.escapeShellArg "UserShell: ${loginShell}"} ]]; then
          printf '%s\n' ${lib.escapeShellArg "setting the login shell of ${username} to ${loginShell}..."} >&2
          /usr/bin/dscl . -create ${lib.escapeShellArg userRecordPath} UserShell ${lib.escapeShellArg loginShell}
        fi
      '';
    };
}
