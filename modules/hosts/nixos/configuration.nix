{ config, inputs, ... }:
let
  primaryUser = config.users.kutsan;
in
{
  flake.nixosConfigurations = inputs.self.lib.mkNixos {
    system = "x86_64-linux";
    host = "nixos";
  };

  flake.modules.nixos.nixos = {
    imports = with inputs.self.modules.nixos; [
      system-desktop
    ];

    systemConstants.primaryUser = primaryUser;

    system.stateVersion = "26.11";

    boot.loader.systemd-boot.enable = true;
    fileSystems."/" = {
      device = "/dev/disk/by-label/nixos";
      fsType = "ext4";
    };
  };
}
