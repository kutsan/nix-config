{
  flake.modules.homeManager.telemetry = {
    home.sessionVariables = {
      DISABLE_TELEMETRY = toString true;
      DO_NOT_TRACK = toString true;
    };
  };
}
