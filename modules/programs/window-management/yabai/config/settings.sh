readonly SPACE_PADDING=10
readonly WINDOW_GAP=8
readonly EXTERNAL_BAR_PADDING=30

yabai --message config \
	layout bsp \
	window_placement second_child \
	external_bar "all:$((EXTERNAL_BAR_PADDING - WINDOW_GAP / 2)):0"

yabai --message config \
	window_native_tabs on \
	window_size_constraints on \
	window_size_steps on \
	stack_indicator on

yabai --message config \
	top_padding "$SPACE_PADDING" \
	bottom_padding "$SPACE_PADDING" \
	left_padding "$SPACE_PADDING" \
	right_padding "$SPACE_PADDING" \
	window_gap "$WINDOW_GAP"
