{
  flake.modules.darwin.google-chrome =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # Chrome replaces its own bundle when it updates, so the copy belongs to the login user
      # and is only placed when it is missing.
      system.activationScripts.applications.text = lib.mkAfter ''
        if [[ ! -e "/Applications/Google Chrome.app" ]]; then
          printf '%s\n' "seeding /Applications/Google Chrome.app..." >&2
          ${lib.getExe pkgs.rsync} --archive --chmod=u+w --chown=${config.system.primaryUser}:admin -- \
            "${pkgs.google-chrome}/Applications/Google Chrome.app/" "/Applications/Google Chrome.app"
        fi
      '';

      nixpkgs.config.allowUnfreePackages = [ "google-chrome" ];

      defaultApplications.webBrowser = "com.google.Chrome";
    };
}
