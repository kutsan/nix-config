{
  flake.modules.nixos.nh = {
    programs.nh.clean = {
      enable = true;
      extraArgs = "--keep 10 --keep-since 90d";
    };
  };
}
