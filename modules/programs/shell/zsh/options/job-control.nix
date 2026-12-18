{
  flake.modules.homeManager.zsh = {
    programs.zsh.setOptions = [
      "LONG_LIST_JOBS" # Display PID when suspending processes as well.
    ];
  };
}
