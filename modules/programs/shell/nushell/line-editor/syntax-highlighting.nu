# Color commands by whether they exist.
$env.config.highlight_resolved_externals = true
$env.config.color_config.shape_external_resolved = "light_green"
$env.config.color_config.shape_external = "red"

# Leave the arguments of external commands uncolored.
$env.config.color_config.shape_externalarg = "default"

$env.config.color_config = $env.config.color_config | merge (
	$env.config.color_config
	| transpose name style
	| where name starts-with shape_ and ($it.style | describe) == string
	| update style {|entry| $entry.style | str replace _bold "" }
	| transpose --header-row --as-record
)

# Show errors as red text, without the background.
$env.config.color_config.shape_garbage = "red"
