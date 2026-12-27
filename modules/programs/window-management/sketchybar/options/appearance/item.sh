set -o errexit -o nounset -o pipefail
IFS=$'\n\t'

sketchybar \
	--add event appearance_change AppleInterfaceThemeChangedNotification \
	--add item appearance left \
	--set appearance drawing=off script="${BASH_SOURCE[0]%/*}/update.sh" \
	--subscribe appearance appearance_change
