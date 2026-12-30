{ inputs, ... }:
{
  flake.modules.darwin.determinate = {
    imports = [ inputs.determinate.darwinModules.default ];

    determinateNix.customSettings.use-xdg-base-directories = true;
  };
}
