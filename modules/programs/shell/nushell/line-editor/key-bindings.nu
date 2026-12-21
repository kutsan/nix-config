# Distinguish key combinations that the legacy encoding reports alike.
$env.config.use_kitty_protocol = true

$env.config.keybindings ++= [
	# Insert Mode
	# Ctrl-F accepts the suggestion, or moves the cursor right.
	{
		name: forward_char
		modifier: control
		keycode: char_f
		mode: vi_insert
		event: {
			until: [
				{send: historyhintcomplete}
				{send: menuright}
				{send: right}
			]
		}
	}
	# Ctrl-Alt-F accepts the next word of the suggestion.
	{
		name: forward_word
		modifier: control_alt
		keycode: char_f
		mode: vi_insert
		event: {send: historyhintwordcomplete}
	}
	# Ctrl-U deletes to the start of the line.
	{
		name: backward_kill_line
		modifier: control
		keycode: char_u
		mode: vi_insert
		event: {edit: cutfromlinestart}
	}
	# Tab opens the completion menu with descriptions.
	{
		name: ide_completion_menu
		modifier: none
		keycode: tab
		mode: vi_insert
		event: {
			until: [
				{send: menu, name: ide_completion_menu}
				{send: menunext}
				{edit: complete}
			]
		}
	}

	# Normal Mode
	# `j` and `k` move between lines, not through the history.
	{
		name: down_line
		modifier: none
		keycode: char_j
		mode: vi_normal
		event: {edit: movelinedown}
	}
	{
		name: up_line
		modifier: none
		keycode: char_k
		mode: vi_normal
		event: {edit: movelineup}
	}
]
