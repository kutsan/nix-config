{
  flake.modules.nixos.qmk = {
    hardware.keyboard.qmk.enable = true;
  };

  flake.modules.homeManager.qmk =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      firmwareDirectory = "${config.xdg.dataHome}/qmk-firmware";
    in
    {
      xdg.configFile."qmk/qmk.ini".source = (pkgs.formats.ini { }).generate "qmk.ini" {
        user = {
          qmk_home = firmwareDirectory;
          keyboard = "keychron/v4/ansi";
          keymap = "main";
        };
      };

      # QMK writes its build output into its own folder, so the pinned source is copied out of
      # the store.
      home.activation.qmkFirmware = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run ${lib.getExe' pkgs.coreutils "mkdir"} --parents -- ${lib.escapeShellArg firmwareDirectory}
        run ${lib.getExe pkgs.rsync} ''${VERBOSE_ARG:+"$VERBOSE_ARG"} --archive --delete --chmod=u+w -- \
          ${pkgs.local.qmk-firmware}/ ${lib.escapeShellArg firmwareDirectory}/
      '';
    };
}
