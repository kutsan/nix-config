# Atuin keeps the history, so Nushell doesn't write its own file.
$env.config.history.path = null

$env.config.hinter.closure = {|context|
	if ($context.line | is-empty) { return null }

	let suggestion = with-env {ATUIN_QUERY: $context.line} {
		""
		| ^atuin search --cmd-only --author '$all-user' --limit 1 --search-mode prefix
		| complete
		| get stdout
		| str trim --right --char "\n"
	}

	if ($suggestion | str starts-with $context.line) {
		$suggestion
		| str substring --grapheme-clusters ($context.line | str length --grapheme-clusters)..
	}
}
