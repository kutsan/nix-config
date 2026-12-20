$env.config.color_config = $env.config.color_config | merge (
	$env.config.color_config
	| transpose name style
	| where name starts-with shape_ and ($it.style | describe) == string
	| update style {|entry| $entry.style | str replace _bold "" }
	| transpose --header-row --as-record
)

$env.config.color_config.shape_garbage.attr = "n"
