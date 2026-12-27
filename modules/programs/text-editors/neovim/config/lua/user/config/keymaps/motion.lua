local keymap = vim.keymap

keymap.set({ 'o', 'x' }, 'ae', function()
	local select_entire_buffer = require('user.api.keymaps.select_entire_buffer').select_entire_buffer

	select_entire_buffer()
end, { silent = true, desc = 'Entire buffer' })

keymap.set('o', 'i_', function()
	vim.cmd.normal({ '^vg_', bang = true })
end, { silent = true, desc = 'Inner line' })
keymap.set('x', 'i_', function()
	vim.cmd.normal({ '^og_', bang = true })
end, { silent = true, desc = 'Inner line' })
