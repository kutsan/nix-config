{ inputs, ... }:
{
  perSystem =
    {
      lib,
      pkgs,
      system,
      ...
    }:
    let
      hosts = lib.filter (host: host.pkgs.stdenv.hostPlatform.system == system) (
        lib.attrValues inputs.self.nixosConfigurations
      );
    in
    {
      checks = lib.mkIf (hosts != [ ]) {
        nixos-home-checks = pkgs.linkFarmFromDrvs "nixos-home-checks" (
          lib.concatMap (
            host: lib.concatMap (user: user.home.checks) (lib.attrValues host.config.home-manager.users)
          ) hosts
        );
      };
    };
}
