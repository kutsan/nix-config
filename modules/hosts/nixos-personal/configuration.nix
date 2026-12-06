{ config, inputs, ... }:
let
  primaryUser = config.users.kutsan;
in
{
  flake.nixosConfigurations = inputs.self.lib.mkNixos {
    system = "x86_64-linux";
    host = "nixos-personal";
  };

  flake.modules.nixos.nixos-personal = {
    imports = with inputs.self.modules.nixos; [
      system-desktop
      personal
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
