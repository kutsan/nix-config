local keymap = vim.keymap

local is_mac = vim.fn.has('mac') == 1

keymap.set({ 'i', 's' }, '<Tab>', function()
	return '<Tab>'
end, { expr = true, silent = true, desc = 'Tab without the built-in snippet navigation' })
keymap.set({ 'i', 's' }, '<S-Tab>', function()
	return '<S-Tab>'
end, { expr = true, silent = true, desc = 'Shift-Tab without the built-in snippet navigation' })

keymap.set('n', '\\w', function()
	vim.cmd.write({
		mods = { silent = true },
	})
end, { silent = true, desc = 'Save file' })

keymap.set('n', '<C-i>', '<C-i>', { desc = 'Keep <C-i> separate from <Tab>' })

keymap.set('n', is_mac and '<D-[>' or '<A-Left>', '<C-o>', { desc = 'Jump back' })
keymap.set('n', is_mac and '<D-]>' or '<A-Right>', '<C-i>', { desc = 'Jump forward' })

keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Focus window below' })
keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Focus window above' })
keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Focus window to the left' })
keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Focus window to the right' })

keymap.set('n', '<Esc>', function()
	local multicursor_namespace = vim.api.nvim_create_namespace('nvim.multicursor')

	vim.api.nvim_buf_clear_namespace(0, multicursor_namespace, 0, -1)
end, { desc = 'Clear multicursors' })

keymap.set('n', '<C-w>C', function()
	vim.cmd.tabclose()
end, { silent = true, desc = 'Close the current tab page' })

keymap.set('n', '<C-w>O', function()
	vim.cmd.tabonly()
end, { silent = true, desc = 'Close every tab page but the current one' })

keymap.set('n', '<Tab>', 'za', { desc = 'Toggle fold' })

keymap.set('n', 'x', '"_x', { desc = 'Delete character without yanking it' })

keymap.set('n', 'c*', function()
	local word_under_cursor = vim.fn.expand('<cword>')
	local escaped_word = vim.fn.escape(word_under_cursor, '/\\')

	local pattern = '\\<' .. escaped_word .. '\\>\\C'
	vim.fn.setreg('/', pattern)

	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('cgn', true, false, true), 'n', false)
end, { desc = 'Refactor word under cursor, forward' })
keymap.set('n', 'c#', function()
	local word_under_cursor = vim.fn.expand('<cword>')
	local escaped_word = vim.fn.escape(word_under_cursor, '/\\')

	local pattern = '\\<' .. escaped_word .. '\\>\\C'
	vim.fn.setreg('/', pattern)

	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('cgN', true, false, true), 'n', false)
end, { desc = 'Refactor word under cursor, backward' })

vim.keymap.set({ 'i', 's' }, '<C-j>', function()
	if vim.snippet.active({ direction = 1 }) then
		vim.snippet.jump(1)
	end
end, { silent = true, desc = 'Jump to the next snippet placeholder' })
vim.keymap.set({ 'i', 's' }, '<C-k>', function()
	if vim.snippet.active({ direction = -1 }) then
		vim.snippet.jump(-1)
	end
end, { silent = true, desc = 'Jump to the previous snippet placeholder' })

keymap.set(
	{ 'n', 'x' },
	'k',
	"v:count == 0 ? 'gk' : 'k'",
	{ expr = true, silent = true, desc = 'Up, by display line when wrapped' }
)
keymap.set(
	{ 'n', 'x' },
	'j',
	"v:count == 0 ? 'gj' : 'j'",
	{ expr = true, silent = true, desc = 'Down, by display line when wrapped' }
)

keymap.set({ 'n', 'x' }, '<D-c>', '"*y', { desc = 'Copy to system clipboard' })

keymap.set('n', '<C-e>', '3<C-e>', { desc = 'Scroll down faster' })
keymap.set('n', '<C-y>', '3<C-y>', { desc = 'Scroll up faster' })

keymap.set('n', '<S-Up>', '2<C-w>+', { desc = 'Increase window height' })
keymap.set('n', '<S-Down>', '2<C-w>-', { desc = 'Decrease window height' })
keymap.set('n', '<S-Right>', '2<C-w>>', { desc = 'Increase window width' })
keymap.set('n', '<S-Left>', '2<C-w><', { desc = 'Decrease window width' })

keymap.set('n', 'J', '<Nop>', { desc = 'Disabled to prevent accidental line joining' })

keymap.set('n', '\\q', function()
	local buffer = require('user.api.keymaps.buffer')
	buffer.remove({ force = false })
end, { silent = true, desc = 'Remove buffer, keeping the window layout' })
keymap.set('n', '\\Q', function()
	local buffer = require('user.api.keymaps.buffer')
	buffer.remove({ force = true })
end, { silent = true, desc = 'Force remove buffer, keeping the window layout' })

keymap.set('n', 'cos', function()
	vim.o.spell = not vim.o.spell
end, { desc = 'Toggle spell' })
keymap.set('n', 'cow', function()
	vim.o.wrap = not vim.o.wrap
end, { desc = 'Toggle wrap' })
keymap.set('n', 'coh', function()
	vim.cmd.nohlsearch()
end, { desc = 'Clear search highlight' })
keymap.set('n', 'coH', function()
	vim.o.hlsearch = not vim.o.hlsearch
end, { desc = 'Toggle hlsearch' })
keymap.set('n', 'coD', function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = 'Toggle diagnostics' })

keymap.set(
	'n',
	'gV',
	"'`[' .. strpart(getregtype(), 0, 1) .. '`]'",
	{ expr = true, desc = 'Select last changed or yanked area' }
)

vim.keymap.set('n', '<Space>u', function()
	vim.cmd.packadd('nvim.undotree')

	local undotree = require('undotree')
	undotree.open()
end, { desc = 'Undo history' })
