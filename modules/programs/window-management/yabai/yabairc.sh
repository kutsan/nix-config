#!/usr/bin/env bash

set -o errexit -o nounset -o pipefail
shopt -s inherit_errexit nullglob
IFS=$'\n\t'

export LC_ALL=C TZ=UTC
unset CDPATH
umask u=rwx,go=rx

main() {
	local -r config_directory="$1"
	local name

	for name in settings rules signals; do
		# shellcheck source=/dev/null
		source "$config_directory/$name.sh"
	done
}

main "${0%/*}/config"
