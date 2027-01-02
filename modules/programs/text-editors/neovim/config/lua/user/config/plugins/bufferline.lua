local bufferline = require('bufferline')
local catppuccin_bufferline = require('catppuccin.special.bufferline')

local build_theme_highlights = catppuccin_bufferline.get_theme({ styles = {} })

-- The theme gives a tab whose buffer is shown in an unfocused window the background of a hidden one
---@return table<string, vim.api.keyset.highlight>
local function build_highlights()
	---@type table<string, vim.api.keyset.highlight>
	local highlights = build_theme_highlights()

	for name, highlight in pairs(highlights) do
		if vim.endswith(name, '_visible') then
			highlight.bg = highlights.buffer_selected.bg
		end
	end

	return highlights
end

---@type bufferline.UserConfig
local opts = {
	highlights = build_highlights,
	options = {
		show_buffer_close_icons = false,
		show_close_icon = false,
		indicator = { style = 'none' },
		separator_style = { '', '' },
		left_trunc_marker = '', -- U+F060
		right_trunc_marker = '', -- U+F061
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
