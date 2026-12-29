vim.api.nvim_create_autocmd('TermOpen', {
	desc = 'Start insert mode in terminal buffer.',
	group = vim.api.nvim_create_augroup('user.terminal.settings', { clear = true }),
	callback = function()
		vim.cmd.startinsert()
	end,
})
