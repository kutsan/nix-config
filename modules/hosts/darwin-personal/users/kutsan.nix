{ inputs, ... }:
{
  flake.modules.darwin.darwin-personal = {
    imports = with inputs.self.modules.darwin; [
      kutsan
    ];

    systemConstants.username = "kutsan";
  };
}
