{
  flake.modules.darwin.discord =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # Discord replaces its own bundle when it updates, so the copy belongs to the login user
      # and is only placed when it is missing.
      system.activationScripts.applications.text = lib.mkAfter ''
        if [[ ! -e "/Applications/Discord.app" ]]; then
          printf '%s\n' "seeding /Applications/Discord.app..." >&2
          ${lib.getExe pkgs.rsync} --archive --chmod=u+w --chown=${config.system.primaryUser}:admin -- \
            ${pkgs.local.discord}/Applications/Discord.app/ "/Applications/Discord.app"
        fi
      '';
    };
}
