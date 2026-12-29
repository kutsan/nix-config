vim.o.mouse = { -- Modes where the mouse works.
	'n', -- Normal mode.
	'v', -- Visual mode.
}
vim.o.iminsert = 1 -- Use the language mappings while typing text.
vim.o.timeoutlen = 500 -- Wait up to 500 ms for the rest of a mapped key sequence.
vim.o.ttimeoutlen = 0 -- Don't wait for the rest of a terminal key code.
vim.o.updatetime = 500 -- Write the swap file and fire CursorHold after 500 ms without typing.
