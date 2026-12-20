# Hide the startup banner.
$env.config.show_banner = false

# Match completions fuzzily rather than by prefix.
$env.config.completions.algorithm = "fuzzy"

# Hide the marker that an open menu adds to the prompt.
$env.config.menus = $env.config.menus | update marker ""
