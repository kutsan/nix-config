{ inputs, ... }:
{
  flake.modules.nixos.nixos-personal = {
    imports = with inputs.self.modules.nixos; [
      system-desktop
      personal
    ];

    system.stateVersion = "26.11";

    boot.loader.systemd-boot.enable = true;
    fileSystems."/" = {
      device = "/dev/disk/by-label/nixos";
      fsType = "ext4";
    };
  };
}
