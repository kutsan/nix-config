# shellcheck disable=SC1091,SC1090

set -o errexit -o nounset -o pipefail
IFS=$'\n\t'

if [ -n "${style_loaded:-}" ]; then
	return 0
fi
readonly style_loaded=1

script_dir="${BASH_SOURCE[0]%/*}"

# macOS only sets this key, to `Dark`, while the appearance is dark
appearance="$(/usr/bin/defaults read -globalDomain AppleInterfaceStyle 2>/dev/null || printf 'Light')"
readonly appearance
readonly theme="${appearance,,}"

source "$script_dir/themes/$theme.sh"
source "$script_dir/tokens.sh"
