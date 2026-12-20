$env.config.keybindings ++= [
	# Insert Mode
	# Ctrl-F accepts the suggestion like the right arrow, and otherwise moves the cursor.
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
	# By default no key deletes back to the start of the line.
	{
		name: backward_kill_line
		modifier: control
		keycode: char_u
		mode: vi_insert
		event: {edit: cutfromlinestart}
	}

	# Normal Mode
	# By default `j` and `k` walk the history.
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
