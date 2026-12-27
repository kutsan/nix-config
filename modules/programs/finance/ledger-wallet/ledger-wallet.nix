{
  flake.modules.darwin.ledger-wallet =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # Ledger Wallet replaces its own bundle when it updates, so the copy belongs to the
      # login user and is only placed when it is missing.
      system.activationScripts.applications.text = lib.mkAfter ''
        if [[ ! -e "/Applications/Ledger Wallet.app" ]]; then
          printf '%s\n' "seeding /Applications/Ledger Wallet.app..." >&2
          ${lib.getExe pkgs.rsync} --archive --chmod=u+w --chown=${config.system.primaryUser}:admin -- \
            "${pkgs.local.ledger-wallet}/Applications/Ledger Wallet.app/" "/Applications/Ledger Wallet.app"
        fi
      '';
    };
}
