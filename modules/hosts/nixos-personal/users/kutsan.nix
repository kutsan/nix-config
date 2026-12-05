{ inputs, ... }:
{
  flake.modules.nixos.nixos-personal = {
    imports = with inputs.self.modules.nixos; [
      kutsan
    ];

    systemConstants.username = "kutsan";
  };
}
