local codediff = require('codediff')
local formatters = require('codediff.ui.explorer.formatters')
local mini_icons = require('mini.icons')

--- @param ctx table
--- @return table
local function format_folder(ctx)
	--- @type string, string
	local glyph, highlight = mini_icons.get('directory', ctx.name)

	return formatters.folder(vim.tbl_extend('force', ctx, {
		icon = ctx.expanded and ctx.icon or glyph,
		icon_hl = highlight,
	}))
end

local function sync_tabline()
	local is_diff_tab = codediff.get_session(vim.api.nvim_get_current_tabpage()) ~= nil

	vim.o.showtabline = is_diff_tab and 0 or 2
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
	local anchor_line = vim.fn.line('v')
	local cursor_line = vim.fn.line('.')
	local first_line = math.min(anchor_line, cursor_line)
	local last_line = math.max(anchor_line, cursor_line)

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
				vim.wo[window][0].winhighlight = 'Normal:CursorColumn,NormalNC:CursorColumn'
			end
		end)
	end,
})

vim.api.nvim_create_autocmd('SessionWritePre', {
	desc = 'Close CodeDiff tabs, which a session cannot restore.',
	group = vim.api.nvim_create_augroup('user.plugin.codediff.session', { clear = true }),
	callback = function()
		for _, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
			if #vim.api.nvim_list_tabpages() > 1 and codediff.get_session(tabpage) then
				vim.cmd.tabclose(vim.api.nvim_tabpage_get_number(tabpage))
			end
		end
	end,
})

local tabline_group = vim.api.nvim_create_augroup('user.plugin.codediff.tabline', { clear = true })

vim.api.nvim_create_autocmd('TabEnter', {
	desc = 'Hide the tabline in a CodeDiff tab and show it in every other.',
	group = tabline_group,
	callback = sync_tabline,
})

vim.api.nvim_create_autocmd('User', {
	desc = 'Hide the tabline when a CodeDiff view opens.',
	group = tabline_group,
	pattern = 'CodeDiffOpen',
	callback = sync_tabline,
})
