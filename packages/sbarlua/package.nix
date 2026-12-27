{ pkgs }:
pkgs.sbarlua.overrideAttrs {
  patches = [
    # FIX: Drop once SbarLua merges the pull request.
    # SbarLua keeps every `exec` and `delay` callback for the life of the process.
    # https://github.com/FelixKratz/SbarLua/issues/66
    # https://github.com/FelixKratz/SbarLua/pull/67
    ./patches/release-callback-references.patch
  ];
}
