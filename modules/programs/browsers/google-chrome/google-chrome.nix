{
  flake.modules.darwin.google-chrome = {
    homebrew.casks = [
      "google-chrome"
    ];

    defaultApplications.webBrowser = "com.google.Chrome";

    home-manager.sharedModules = [
      {
        manualSetup.google-chrome = [
          "Sign in to Google Chrome."
        ];
      }
    ];
  };
}
