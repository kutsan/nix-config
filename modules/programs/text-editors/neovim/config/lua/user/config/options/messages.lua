vim.o.ruler = false -- Don't show the cursor position in the command line.
vim.o.showcmd = false -- Don't show partly typed commands in the last line.
vim.o.showmode = false -- Don't show the mode, like "-- INSERT --".
vim.o.cmdheight = 0 -- Hide the command line until it's needed.
vim.o.shortmess = { -- Shorten or hide messages.
	'l', -- "999L, 888B" instead of "999 lines, 888 bytes".
	'm', -- "[+]" instead of "[Modified]".
	'r', -- "[RO]" instead of "[readonly]".
	'w', -- "[w]" and "[a]" instead of "written" and "appended".
	'o', -- Replace the message for writing a file with the next message for reading one.
	'O', -- Let the message for reading a file replace any earlier message.
	's', -- No "search hit BOTTOM, continuing at TOP" messages.
	't', -- Cut long file messages at the start.
	'T', -- Cut other long messages in the middle.
	'I', -- No intro message on startup.
	'c', -- No messages from the completion menu.
	'C', -- No messages while scanning for completion matches.
	'F', -- No file info when editing a file.
	'W', -- No "written" or "[w]" when writing a file.
	'u', -- No messages for undo and redo.
}
vim.o.messagesopt = { -- How messages are shown.
	'hit-enter', -- Ask to press Enter after a message longer than the command line.
	'history:500', -- Remember the last 500 messages.
	'progress:c', -- Show progress messages in the command line.
	'timeout:5000', -- Keep a message in the message window for 5 seconds.
	'pager:<CR>', -- Open the output of a typed command in the pager with Enter.
}
vim.o.report = 1000 -- Report changed lines only when more than 1000 change.

-- Enable the new experimental UI for Neovim.
require('vim._core.ui2').enable({
	msg = {
		targets = {
			-- Messages can arrive while typing, so they show in the corner and time out.
			default = 'msg',

			-- What a typed command prints stays in the command line. Matched before the kinds below.
			typed_cmd = 'cmd',

			-- Long output from mappings and plugins stays in the pager until the next key.
			echoerr = 'pager',
			lua_error = 'pager',
			rpc_error = 'pager',
			list_cmd = 'pager',
			verbose = 'pager',
			shell_cmd = 'pager',
			shell_out = 'pager',
			shell_err = 'pager',
			shell_ret = 'pager',
		},
	},
})
