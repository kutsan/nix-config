{
  flake.modules.darwin.login = {
    home-manager.sharedModules = [
      {
        # Hides the "Last login" message macOS's `login` prints when a terminal starts the shell.
        home.file.".hushlogin".text = "";
      }
    ];
  };
}
