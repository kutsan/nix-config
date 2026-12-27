set -o errexit -o nounset -o pipefail
shopt -s inherit_errexit
IFS=$'\n\t'

is_installed() {
	local -r archive_path=$1 stamp_path=$2

	[[ -f $stamp_path && "$(<"$stamp_path")" == "$archive_path" ]]
}

decrypt_archive() {
	local -r archive_path=$1 key_file_path=$2 output_path=$3

	age --decrypt --identity "$key_file_path" --output "$output_path" "$archive_path"
}

extract_archive() {
	local -r tarball_path=$1 output_directory=$2 verbose_argument=$3

	mkdir -- "$output_directory"
	tar ${verbose_argument:+"$verbose_argument"} --extract --gzip --file "$tarball_path" \
		--directory "$output_directory"
}

replace_fonts() {
	local -r source_directory=$1 install_directory=$2 verbose_argument=$3

	mkdir -p -- "$install_directory"
	rsync ${verbose_argument:+"$verbose_argument"} --archive --delete -- \
		"$source_directory/" "$install_directory/"
}

main() {
	local verbose_argument=''

	if [[ $1 == --verbose ]]; then
		verbose_argument=$1
		shift
	fi

	local -r archive_path=$1 key_file_path=$2 install_directory=$3
	local -r stamp_path="$install_directory/.source"

	if is_installed "$archive_path" "$stamp_path"; then
		return 0
	fi

	if [[ ! -f $key_file_path ]]; then
		printf 'Skipping the personal fonts until %s exists.\n' "$key_file_path" >&2
		return 0
	fi

	local staging_directory
	staging_directory=$(mktemp -d)

	(
		trap 'rm -rf -- "$staging_directory"' EXIT

		local -r tarball_path="$staging_directory/fonts.tar.gz"
		local -r fonts_directory="$staging_directory/fonts"

		if ! decrypt_archive "$archive_path" "$key_file_path" "$tarball_path"; then
			printf 'Skipping the personal fonts because %s cannot decrypt them.\n' "$key_file_path" >&2
			exit 0
		fi

		extract_archive "$tarball_path" "$fonts_directory" "$verbose_argument"
		replace_fonts "$fonts_directory" "$install_directory" "$verbose_argument"

		printf '%s\n' "$archive_path" >"$stamp_path"
		printf 'Installed the personal fonts into %s.\n' "$install_directory"
	)
}

main "$@"
