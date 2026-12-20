# Create a temporary directory and `cd` into it.
def --env scratch [name?: string]: nothing -> string {
	let directory = mktemp --directory --tmpdir (
		[scratch $name XXXXXX] | compact | str join .
	)

	# A failure has to reach the prompt instead of being caught here.
	cd $directory # nu-lint-ignore: catch_builtin_error_try
	$directory
}
