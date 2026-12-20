{ inputs, ... }:
let
  vendorAutoloadFolder = "/share/nushell/vendor/autoload";

  sharedModule = {
    # Packages ship their Nushell completions in this folder, and Nushell loads them from the
    # profiles.
    environment.pathsToLink = [ vendorAutoloadFolder ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.nushell ];
  };
in
{
  flake.modules.nixos.nushell =
    { config, pkgs, ... }:
    {
      imports = [ sharedModule ];

      environment.systemPackages = [ pkgs.nushell ];
      environment.shells = [ pkgs.nushell ];
      users.users.${config.systemConstants.primaryUser.username}.shell = pkgs.nushell;
    };

  flake.modules.darwin.nushell =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.systemConstants.primaryUser) username;
      inherit (config.home-manager.users.${username}) home xdg;

      # macOS starts the login shell without the XDG variables, and Nushell picks its folders
      # before it reads any config.
      nushell = pkgs.symlinkJoin {
        inherit (pkgs.nushell) name passthru;
        paths = [ pkgs.nushell ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
        postBuild = ''
          wrapProgram "$out/bin/nu" \
            --set-default XDG_CONFIG_HOME ${lib.escapeShellArg xdg.configHome} \
            --set-default XDG_DATA_HOME ${lib.escapeShellArg xdg.dataHome} \
            --set-default NU_VENDOR_AUTOLOAD_DIR ${lib.escapeShellArg "${home.profileDirectory}${vendorAutoloadFolder}"}
        '';
      };

      setLoginShell = pkgs.writeShellApplication {
        name = "set-login-shell";
        text = builtins.readFile ./scripts/darwin-set-login-shell.sh;
      };
    in
    {
      imports = [ sharedModule ];

      environment.systemPackages = [ nushell ];
      environment.shells = [ nushell ];

      system.activationScripts.postActivation.text = lib.escapeShellArgs [
        (lib.getExe setLoginShell)
        username
        "/run/current-system/sw${nushell.shellPath}"
      ];
    };

  flake.modules.homeManager.nushell =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      startupFile = name: config.home.file."${config.programs.nushell.configDir}/${name}".source;
    in
    {
      imports = with inputs.self.modules.homeManager; [
        carapace
        starship
      ];

      programs.nushell = {
        enable = true;

        # The system module installs nushell, so the profile doesn't need a second copy.
        package = null;

        extraConfig = lib.concatMapStrings (file: "source ${file}\n") (
          lib.filter (lib.hasSuffix ".nu") (lib.filesystem.listFilesRecursive ./.)
        );
      };

      home.checks = [
        (pkgs.runCommand "check-nushell-config"
          {
            nativeBuildInputs = with pkgs; [
              nushell
              writableTmpDirAsHomeHook
            ];
          }
          ''
            nu \
              --config ${startupFile "config.nu"} \
              --env-config ${startupFile "env.nu"} \
              --commands ""
            touch "$out"
          ''
        )
      ];
    };
}
