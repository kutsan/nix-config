{
  inputs = {
    # Core
    nixpkgs = {
      url = "https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/0.1";
    };
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree = {
      url = "github:vic/import-tree";
    };
    pkgs-by-name-for-flake-parts = {
      url = "github:drupol/pkgs-by-name-for-flake-parts";
    };

    # System
    determinate = {
      url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Homebrew
    nix-homebrew = {
      url = "github:zhaofengli/nix-homebrew";
    };
    homebrew-cask = {
      url = "github:Homebrew/homebrew-cask";
      flake = false;
    };
    homebrew-docker = {
      url = "github:docker/homebrew-tap";
      flake = false;
    };
    homebrew-jackielii = {
      url = "github:jackielii/homebrew-tap";
      flake = false;
    };

    # Personal
    kutsan-fonts = {
      url = "github:kutsan/fonts";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    kutsan-skills = {
      url = "github:kutsan/skills";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    kutsan-wallpapers = {
      url = "github:kutsan/wallpapers";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    poisonbloom = {
      url = "github:kutsan/poisonbloom";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    seikai = {
      url = "github:kutsan/seikai";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Programs
    rex-luals = {
      url = "github:donofriov/rex-luals";
      flake = false;
    };
    zed-extensions = {
      url = "github:SwornSystems/nix-zed-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
