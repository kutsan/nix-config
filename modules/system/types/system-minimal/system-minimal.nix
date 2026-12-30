{ inputs, ... }:
let
  selectStaticChecks =
    system:
    builtins.attrValues (
      removeAttrs inputs.self.checks.${system} [
        "flake-darwin-evaluation"
        "flake-nixos-evaluation"
        "nixos-home-checks"
      ]
    );

  sharedModule = {
    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
  };
in
{
  flake.modules.nixos.system-minimal =
    { pkgs, ... }:
    {
      imports = [
        sharedModule
        inputs.self.modules.nixos.nh
      ];

      system.checks = selectStaticChecks pkgs.stdenv.hostPlatform.system;

      nix.settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        use-xdg-base-directories = true;
      };
    };

  flake.modules.darwin.system-minimal =
    { pkgs, ... }:
    {
      imports = [
        sharedModule
        inputs.self.modules.darwin.determinate
        inputs.self.modules.darwin.locale
      ];

      system.systemBuilderArgs.passedChecks = builtins.concatStringsSep " " (
        selectStaticChecks pkgs.stdenv.hostPlatform.system
      );
    };

  flake.modules.homeManager.system-minimal = {
    imports = with inputs.self.modules.homeManager; [
      locale
      manual-setup
      telemetry
      xdg-user-dirs
    ];

    home.stateVersion = "26.11";

    nix.registry.nixpkgs.flake = inputs.nixpkgs;

    xdg.enable = true;
    xdg.localBinInPath = true;
  };
}
