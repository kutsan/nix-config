{
  flake.modules.darwin.figma = {
    homebrew.casks = [
      "figma"
    ];

    home-manager.sharedModules = [
      {
        manualSetup.figma = [
          "Sign in to Figma."
        ];
      }
    ];
  };
}
