shopt -s inherit_errexit nullglob
IFS=$'\n\t'

export LC_ALL=C TZ=UTC
unset CDPATH
umask u=rwx,go=rx

print_usage() {
	printf '%s\n' 'usage: install-personal-fonts [--verbose] [--] <archive> <key-file> <install-directory>'
}

is_installed() {
	local -r archive_path="$1" stamp_path="$2"

	[[ -f "$stamp_path" && "$(<"$stamp_path")" == "$archive_path" ]]
}

decrypt_archive() {
	local -r archive_path="$1" key_file_path="$2" output_path="$3"

	age --decrypt --identity "$key_file_path" --output "$output_path" -- "$archive_path"
}

extract_archive() {
	local -r tarball_path="$1" output_directory="$2" verbose_argument="$3"

	mkdir -- "$output_directory"
	tar ${verbose_argument:+"$verbose_argument"} --extract --gzip --file "$tarball_path" \
		--directory "$output_directory"
}

replace_fonts() {
	local -r source_directory="$1" install_directory="$2" verbose_argument="$3"

	mkdir --parents -- "$install_directory"
	rsync ${verbose_argument:+"$verbose_argument"} --archive --delete -- \
		"$source_directory/" "$install_directory/"
}

main() {
	local -r staging_directory="$1"
	shift

	local verbose_argument=''

	while (($# > 0)); do
		case "$1" in
		--verbose)
			verbose_argument="$1"
			shift
			;;
		--help | -h)
			print_usage
			return 0
			;;
		--)
			shift
			break
			;;
		-*)
			print_usage >&2
			return 2
			;;
		*)
			break
			;;
		esac
	done

	readonly verbose_argument

	if (($# != 3)); then
		print_usage >&2
		return 2
	fi

	local -r archive_path="$1" key_file_path="$2" install_directory="$3"
	local -r stamp_path="$install_directory/.source"
	local -r tarball_path="$staging_directory/fonts.tar.gz"
	local -r fonts_directory="$staging_directory/fonts"

	if is_installed "$archive_path" "$stamp_path"; then
		return 0
	fi

	if [[ ! -f "$key_file_path" ]]; then
		printf 'Skipping the personal fonts until %s exists.\n' "$key_file_path" >&2
		return 0
	fi

	if ! decrypt_archive "$archive_path" "$key_file_path" "$tarball_path"; then
		printf 'Skipping the personal fonts because %s cannot decrypt them.\n' "$key_file_path" >&2
		return 0
	fi

	extract_archive "$tarball_path" "$fonts_directory" "$verbose_argument"
	replace_fonts "$fonts_directory" "$install_directory" "$verbose_argument"

	printf '%s\n' "$archive_path" >"$stamp_path"
	printf 'Installed the personal fonts into %s.\n' "$install_directory"
}

STAGING_DIRECTORY="$(mktemp --directory)"
readonly STAGING_DIRECTORY
trap 'rm --recursive --force -- "$STAGING_DIRECTORY"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

main "$STAGING_DIRECTORY" "$@"
