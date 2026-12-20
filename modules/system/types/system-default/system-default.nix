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

    home-manager.sharedModules = [ inputs.self.modules.homeManager.system-default ];
  };

  flake.modules.darwin.system-default = {
    imports =
      with inputs.self.modules.darwin;
      [
        system-minimal
        home-manager
        homebrew
        login
        networking
        primary-user
        xdg-user-dirs
      ]
      ++ (with inputs.self.modules.generic; [
        pkgs-by-name
        system-constants
      ]);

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
