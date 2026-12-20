# Hide the startup banner.
$env.config.show_banner = false

# Hide the marker that an open menu adds to the prompt.
$env.config.menus = $env.config.menus | update marker ""

# Dim the table borders.
$env.config.color_config.separator = "dark_gray"
