readonly SCRIPTS_DIR="${BASH_SOURCE[0]%/config/*}/scripts"

readonly RECOVER_FOCUS='yabai --message query --windows --window > /dev/null 2>&1 || yabai --message window --focus mouse'

yabai --message signal \
	--add event=window_destroyed action="$RECOVER_FOCUS"
yabai --message signal \
	--add event=application_terminated action="$RECOVER_FOCUS"

yabai --message signal \
	--add event=window_focused \
	action="$SCRIPTS_DIR/auto-unzoom.sh \$YABAI_WINDOW_ID"
