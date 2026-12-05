{ inputs, ... }:
{
  flake.modules.darwin.darwin-work = {
    imports = with inputs.self.modules.darwin; [
      kutsan
    ];

    systemConstants.username = "kutsan";
  };
}
