shopt -s inherit_errexit nullglob
IFS=$'\n\t'

export LC_ALL=C TZ=UTC
unset CDPATH
umask u=rwx,go=rx

has_login_shell() {
	local -r user_record_path="$1" login_shell="$2"

	[[ "$(/usr/bin/dscl . -read "$user_record_path" UserShell)" == "UserShell: $login_shell" ]]
}

main() {
	local -r username="$1" login_shell="$2"
	local -r user_record_path="/Users/$username"

	if has_login_shell "$user_record_path" "$login_shell"; then
		return 0
	fi

	printf 'setting the login shell of %s to %s...\n' "$username" "$login_shell" >&2
	/usr/bin/dscl . -create "$user_record_path" UserShell "$login_shell"
}

main "$@"
