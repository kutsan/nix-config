{ inputs, ... }:
{
  flake.modules.nixos.system-default = {
    imports =
      with inputs.self.modules.nixos;
      [
        system-minimal
        home-manager
        primary-user
      ]
      ++ (with inputs.self.modules.generic; [
        pkgs-by-name
        system-constants
      ]);

    systemConstants.configurationPath = "/etc/nixos";

    home-manager.sharedModules = [ inputs.self.modules.homeManager.system-default ];
  };

  flake.modules.darwin.system-default = {
    imports =
      with inputs.self.modules.darwin;
      [
        system-minimal
        determinate
        home-manager
        homebrew
        networking
        primary-user
        xdg-user-dirs
      ]
      ++ (with inputs.self.modules.generic; [
        pkgs-by-name
        system-constants
      ]);

    systemConstants.configurationPath = "/etc/nix-darwin";

    home-manager.sharedModules = [ inputs.self.modules.homeManager.system-default ];
  };

  flake.modules.homeManager.system-default = {
    imports = with inputs.self.modules.homeManager; [
      system-minimal
      sops-nix
      identity
    ];
  };
}
