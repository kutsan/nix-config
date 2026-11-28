{
  flake.modules.darwin.google-chrome = {
    homebrew.casks = [
      "google-chrome"
    ];

    defaultApplications.webBrowser = "com.google.Chrome";
  };
}
