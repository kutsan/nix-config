{
  flake.modules.homeManager.gptfdisk =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.gptfdisk ];
    };
}
