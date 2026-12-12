local codediff = require('codediff')
local formatters = require('codediff.ui.explorer.formatters')
local mini_icons = require('mini.icons')

--- @param ctx table
local function format_folder(ctx)
	local glyph, highlight = mini_icons.get('directory', ctx.name)

	return formatters.folder(vim.tbl_extend('force', ctx, {
		icon = ctx.expanded and ctx.icon or glyph,
		icon_hl = highlight,
	}))
end

local opts = {
	explorer = {
		view_mode = 'tree',
		indent_markers = true,
		line_stats = {
			enabled = true,
		},
		icons = {
			folder_open = '󰝰', -- U+F0770
		},
		formatters = {
			folder = format_folder,
		},
	},
	keymaps = {
		view = {
			toggle_layout = '<leader>t',
			close_on_open_in_prev_tab = true,
		},
	},
	diff = {
		highlight_added_deleted_files = true,
		gutter_signs = true,
	},
}

codediff.setup(opts)

vim.keymap.set('n', '<Space>gd', function()
	vim.cmd.CodeDiff()
end, { silent = true, desc = 'Toggle codediff' })

vim.keymap.set('n', '<Space>gl', function()
	vim.cmd.CodeDiff({ 'history', '%' })
end, { silent = true, desc = 'File history (current file)' })

vim.keymap.set('x', '<Space>gl', function()
	local first_line = vim.fn.line('v')
	local last_line = vim.fn.line('.')

	if first_line > last_line then
		first_line, last_line = last_line, first_line
	end

	vim.cmd({
		cmd = 'CodeDiff',
		args = { 'history' },
		range = { first_line, last_line },
	})
end, { silent = true, desc = 'File history (selected lines)' })

vim.keymap.set('n', '<Space>gL', function()
	vim.cmd.CodeDiff({ 'history' })
end, { silent = true, desc = 'File history (all files)' })

vim.api.nvim_create_autocmd({ 'FileType', 'BufWinEnter' }, {
	desc = 'Set the background of the CodeDiff explorer panel.',
	group = vim.api.nvim_create_augroup('user.plugin.codediff.explorer_background', { clear = true }),
	callback = function(event)
		if vim.bo[event.buf].filetype ~= 'codediff-explorer' then
			return
		end

		vim.schedule(function()
			for _, window in ipairs(vim.fn.win_findbuf(event.buf)) do
				vim.wo[window].winhighlight = 'Normal:CursorColumn,NormalNC:CursorColumn'
			end
		end)
	end,
})
