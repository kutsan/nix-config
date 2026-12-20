# Create a temporary directory and enter it.
def --env scratch [name?: string]: nothing -> string {
	let directory = mktemp --directory --tmpdir (
		[scratch $name XXXXXX] | compact | str join .
	)

	# Errors must reach the caller.
	cd $directory # nu-lint-ignore: catch_builtin_error_try
	$directory
}
