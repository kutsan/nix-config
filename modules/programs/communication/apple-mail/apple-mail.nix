{
  flake.modules.darwin.apple-mail = {
    defaultApplications.email = "com.apple.mail";

    launchd.user.agents.apple-mail.serviceConfig = {
      ProgramArguments = [
        "/usr/bin/open"
        "--background"
        "-b"
        "com.apple.mail"
      ];
      RunAtLoad = true;
    };
  };
}
