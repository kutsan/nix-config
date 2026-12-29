{ pkgs }:
pkgs.sketchybar.overrideAttrs {
  patches = [
    # FIX: Drop once SketchyBar centers these items itself.
    # On a display without a notch, items at `q` and `e` meet in the middle,
    # so an uneven group sits off center and covers the items at `center`.
    # https://github.com/FelixKratz/SketchyBar/issues/916
    ./patches/center-notch-items-without-notch.patch
  ];
}
