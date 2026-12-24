{ inputs, ... }:
let
  systemCli = class: {
    imports = with inputs.self.modules.${class}; [
      system-default

      llama-cpp
      nushell
      sbx
      zsh
    ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.system-cli ];
  };
in
{
  flake.modules.nixos.system-cli = systemCli "nixos";

  flake.modules.darwin.system-cli = {
    imports = [
      (systemCli "darwin")
      inputs.self.modules.darwin.docker-desktop
    ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.mole-cleaner ];
  };

  flake.modules.homeManager.system-cli = {
    imports = with inputs.self.modules.homeManager; [
      act
      age
      atuin
      bat
      btop
      delta
      devcontainer
      direnv
      dive
      editorconfig
      exiftool
      fastfetch
      fd
      ffmpeg
      fx
      fzf
      git
      github
      gnupg
      google-cloud-sdk
      google-cloud-sql-proxy
      gptfdisk
      imagemagick
      jq
      lazydocker
      lazygit
      less
      ls-colors
      man
      mise
      neovim
      nmap
      npm
      pnpm
      ripgrep
      rumdl
      rust
      seikai
      sops
      ssh
      tokei
      trash
      tree
      trippy
      yazi
      zk
      zoxide
    ];
  };
}
