{ inputs, ... }:
let
  poisonbloom = inputs.poisonbloom.lib.themes.delta;
in
{
  flake.modules.homeManager.delta = {
    programs.delta.enable = true;

    programs.git.includes = [
      { path = poisonbloom.path; }
      { contents.delta.theme.features = poisonbloom.flavors.dark; }
      { path = ./delta.gitconfig; }
    ];
  };
}
