local conform = require('conform')
local util = require('conform.util')

---@type conform.setupOpts
local opts = {
	formatters_by_ft = {
		lua = { 'stylua' },
		javascript = { 'oxfmt' },
		javascriptreact = { 'oxfmt' },
		typescript = { 'oxfmt' },
		typescriptreact = { 'oxfmt' },
		css = { 'oxfmt' },
		html = { 'oxfmt' },
		yaml = { 'oxfmt' },
		json = { 'oxfmt' },
		jsonc = { 'oxfmt' },
		markdown = { 'oxfmt' },
		typst = { 'typstyle' },
		sh = { 'shfmt' },
		bash = { 'shfmt' },
		zsh = { 'shfmt' },
		nu = { 'nufmt' },
		python = { 'ruff_format' },
		nix = { 'nixfmt' },
	},
	formatters = {
		nixfmt = {
			args = { '--filename', '$FILENAME', '-' },
		},
		nufmt = {
			-- nufmt reads `nufmt.nuon` from its working directory, not from the file's.
			cwd = util.root_file({ 'nufmt.nuon' }),
		},
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = 'fallback',
	},
}

conform.setup(opts)

vim.keymap.set('n', '\\f', function()
	conform.format({
		async = true,
		lsp_format = 'fallback',
	})
end, { desc = 'Format buffer' })

vim.keymap.set('x', '\\f', function()
	local anchor_line = vim.fn.line('v')
	local cursor_line = vim.fn.line('.')
	local start_line = math.min(anchor_line, cursor_line)
	local end_line = math.max(anchor_line, cursor_line)

	local last_line = vim.api.nvim_buf_get_lines(0, end_line - 1, end_line, true)[1]

	conform.format({
		async = true,
		lsp_format = 'fallback',
		range = {
			start = { start_line, 0 },
			['end'] = { end_line, last_line:len() },
		},
	})
end, { desc = 'Format selection' })
