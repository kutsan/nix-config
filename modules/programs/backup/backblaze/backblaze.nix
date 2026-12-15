{
  flake.modules.darwin.backblaze =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      homebrew.casks = [
        "backblaze"
      ];

      home-manager.sharedModules = [
        {
          manualSetup.backblaze = [
            "Open the Backblaze installer in `${config.homebrew.prefix}/Caskroom/backblaze` and sign in."
            "After installing Backblaze, switch the configuration again to apply the exclusion rules."
          ];
        }
      ];

      system.activationScripts.postActivation.text = ''
        if [[ -d /Library/Backblaze.bzpkg/bzdata ]]; then
          ${lib.getExe' pkgs.coreutils "install"} --mode u=rw,g=r,o=r -- ${./exclusion-rules.xml} /Library/Backblaze.bzpkg/bzdata/bzexcluderules_editable.xml
        fi
      '';
    };
}
