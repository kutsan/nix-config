{
  flake.modules.homeManager.mise = {
    programs.mise.enable = true;

    programs.starship.settings.mise = {
      disabled = false;
      format = "[$symbol]($style)";
      style = "bright-black";
    };
  };
}
