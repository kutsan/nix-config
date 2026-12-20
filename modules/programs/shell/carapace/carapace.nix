{
  flake.modules.homeManager.carapace = {
    programs.carapace = {
      enable = true;

      # Zsh has its own completion setup.
      enableZshIntegration = false;
    };
  };
}
