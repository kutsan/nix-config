# Create a temporary directory and `cd` into it.
scratch() {
	local dir
	dir="$(command mktemp -d "${TMPDIR:-/tmp}/scratch.${1:+$1.}XXXXXX")" || return
	builtin cd -- "$dir" && builtin pwd
}
