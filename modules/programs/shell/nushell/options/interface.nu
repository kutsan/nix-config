# By default Nushell prints a welcome message at every start.
$env.config.show_banner = false

# By default a completion has to start with the typed text.
$env.config.completions.algorithm = "fuzzy"

# Nushell shows a menu's marker in place of the prompt symbol while the menu is open.
$env.config.menus = $env.config.menus | update marker ""
