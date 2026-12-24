local bufferline = require('bufferline')

---@type bufferline.UserConfig
local opts = {
	options = {
		show_buffer_close_icons = false,
		show_close_icon = false,
		indicator = { style = 'underline' },
		separator_style = { '', '' },
		diagnostics = 'nvim_lsp',
		style_preset = {
			bufferline.style_preset.no_italic,
			bufferline.style_preset.no_bold,
		},
		offsets = {
			{
				filetype = 'neo-tree',
				highlight = 'Directory',
			},
		},
	},
}

bufferline.setup(opts)

vim.keymap.set('n', '<S-M-[>', function()
	bufferline.cycle(-1)
end, { desc = 'Previous buffer' })
vim.keymap.set('n', '<S-M-]>', function()
	bufferline.cycle(1)
end, { desc = 'Next buffer' })
