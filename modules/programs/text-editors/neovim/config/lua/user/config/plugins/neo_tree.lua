local mini_icons = require('mini.icons')
local neo_tree = require('neo-tree')
local neo_tree_command = require('neo-tree.command')

--- @param icon table
--- @param node table
local function apply_icon(icon, node)
	local category = node.type == 'directory' and 'directory' or 'file'
	--- @type string, string
	local glyph, highlight = mini_icons.get(category, node.name)
	local is_empty = node.loaded and not node:has_children()

	if category == 'file' or not (is_empty or node:is_expanded()) then
		icon.text = glyph
	end

	icon.highlight = highlight
end

--- @param state table
local function select_and_move_down(state)
	local line, column = unpack(vim.api.nvim_win_get_cursor(state.winid))
	local last_line = vim.api.nvim_buf_line_count(state.bufnr)

	state.commands.select(state)
	vim.api.nvim_win_set_cursor(state.winid, { math.min(line + 1, last_line), column })
end

--- @param state table
local function clear_selection_if_any(state)
	if next(state.selected) ~= nil then
		state.commands.clear_selection(state)
	end
end

--- @param command string
--- @return fun(state: table)
local function run_on_selection_or_node(command)
	return function(state)
		--- @type table[]
		local selected_nodes = vim.tbl_map(
			--- @param id string
			--- @return table
			function(id)
				return state.tree:get_node(id)
			end,
			vim.tbl_keys(state.selected)
		)

		if #selected_nodes == 0 then
			state.commands[command](state)
		else
			state.commands[command .. '_visual'](state, selected_nodes)
		end
	end
end

--- @param get_text fun(path: string): string
--- @return fun(state: table)
local function copy_path(get_text)
	return function(state)
		local text = get_text(state.tree:get_node().path)

		vim.fn.setreg('+', text)
		vim.notify(string.format('Copied %s', text))
	end
end

-- Neo-tree turns off line numbers and signs in its windows, but would keep the global status
-- column and fold column.
--- @param window integer
local function hide_status_column(window)
	vim.wo[window][0].statuscolumn = ''
	vim.wo[window][0].foldcolumn = '0'
end

--- @param window integer
local function pin_window(window)
	vim.wo[window][0].winpinned = true
end

--- @param state table
local function open_with_default_app(state)
	local _, error_message = vim.ui.open(state.tree:get_node().path)

	if error_message then
		vim.notify(error_message, vim.log.levels.ERROR)
	end
end

local mappings = {
	window = {
		default = {
			-- Navigation
			['<CR>'] = 'open',
			['<2-LeftMouse>'] = 'open',
			['h'] = 'close_node',
			['l'] = 'open',
			['H'] = 'close_all_nodes',
			['<C-v>'] = 'open_vsplit',
			['<C-s>'] = 'open_split',
			['t'] = 'open_tabnew',
			['o'] = { open_with_default_app, desc = 'open_with_default_app' },
			['q'] = 'close_window',

			-- Sources
			['['] = 'prev_source',
			[']'] = 'next_source',

			-- Selection
			['<Tab>'] = { select_and_move_down, desc = 'select_and_move_down' },
			['<C-r>'] = {
				function(state)
					state.commands.invert_selection(state)
				end,
				desc = 'invert_selection',
			},
			['<Esc>'] = { clear_selection_if_any, desc = 'clear_selection' },

			-- File Operations
			['c'] = 'add',
			['r'] = 'rename',
			['m'] = 'move',
			['y'] = {
				run_on_selection_or_node('copy_to_clipboard'),
				desc = 'copy_to_clipboard',
			},
			['d'] = {
				run_on_selection_or_node('cut_to_clipboard'),
				desc = 'cut_to_clipboard',
			},
			['p'] = 'paste_from_clipboard',
			['u'] = 'clear_clipboard',
			['D'] = { run_on_selection_or_node('trash'), desc = 'trash' },

			-- Copy
			['gyp'] = {
				copy_path(function(path)
					return path
				end),
				desc = 'copy_path',
			},
			['gyd'] = { copy_path(vim.fs.dirname), desc = 'copy_dirname' },
			['gyn'] = { copy_path(vim.fs.basename), desc = 'copy_filename' },
			['gyN'] = {
				copy_path(function(path)
					return vim.fn.fnamemodify(path, ':t:r')
				end),
				desc = 'copy_name_without_extension',
			},

			-- Sorting
			['s'] = {
				'show_help',
				nowait = false,
				config = { title = 'Sort by', prefix_key = 's' },
			},
			['sm'] = { 'order_by_modified', nowait = false },
			['sb'] = { 'order_by_created', nowait = false },
			['se'] = { 'order_by_type', nowait = false },
			['sn'] = { 'order_by_name', nowait = false },
			['ss'] = { 'order_by_size', nowait = false },

			-- View
			['R'] = 'refresh',
			['%'] = 'toggle_auto_expand_width',
			['i'] = 'show_file_details',

			-- Help
			['~'] = 'show_help',
			['<F1>'] = 'show_help',
		},
	},

	filesystem = {
		window = {
			default = {
				-- Navigation
				['-'] = 'navigate_up',
				['.'] = 'set_root',

				-- Search
				['F'] = 'fuzzy_finder',
				['f'] = 'filter_on_submit',
				['<C-x>'] = 'clear_filter',

				-- Sorting
				['sf'] = { 'fuzzy_sorter', nowait = false },
			},
			fuzzy_finder = {
				['<Down>'] = 'move_cursor_down',
				['<C-n>'] = 'move_cursor_down',
				['<Up>'] = 'move_cursor_up',
				['<C-p>'] = 'move_cursor_up',
				['<Esc>'] = 'close',
				['<S-CR>'] = 'close_keep_filter',
				['<C-CR>'] = 'close_clear_filter',
				['<C-w>'] = { '<C-S-w>', raw = true },
				{
					n = {
						['j'] = 'move_cursor_down',
						['k'] = 'move_cursor_up',
						['<Esc>'] = 'close',
						['<S-CR>'] = 'close_keep_filter',
						['<C-CR>'] = 'close_clear_filter',
					},
				},
			},
		},
	},

	buffers = {
		window = {
			default = {
				-- Navigation
				['-'] = 'navigate_up',
				['.'] = 'set_root',

				-- Buffer Operations
				['D'] = 'buffer_delete',
			},
		},
	},

	git_status = {
		window = {
			default = {
				-- Git
				['<Space>'] = 'git_toggle_file_stage',
				['a'] = 'git_add_all',
				['c'] = 'git_commit',
				['d'] = 'git_revert_file',
				['p'] = 'git_pull',
				['P'] = 'git_push',
			},
		},
	},
}

--- @type neotree.Config
local opts = {
	enable_diagnostics = false,
	enable_modified_markers = false,
	popup_border_style = '',
	use_popups_for_input = false,
	use_default_mappings = false,
	default_component_configs = {
		-- The type describes the resolved component, where `default` is required.
		--- @diagnostic disable-next-line: missing-fields
		icon = {
			folder_closed = '󰉋', -- U+F024B
			folder_open = '󰝰', -- U+F0770
			folder_empty = '󰉖', -- U+F0256
			folder_empty_open = '󰷏', -- U+F0DCF
			selected = '󰄬', -- U+F012C
			use_filtered_colors = false,
			provider = apply_icon,
		},
		name = {
			use_filtered_colors = false,
		},
		git_status = {
			symbols = {
				added = '', -- U+F457
				deleted = '', -- U+F458
				modified = '',
				renamed = '', -- U+F45A
				untracked = '', -- U+F420
				ignored = '', -- U+F474
				unstaged = '',
				staged = '', -- U+F4A7
				conflict = '', -- U+F419
			},
		},
	},
	window = {
		mappings = mappings.window.default,
	},
	filesystem = {
		window = {
			mappings = mappings.filesystem.window.default,
			fuzzy_finder_mappings = mappings.filesystem.window.fuzzy_finder,
		},
		filtered_items = {
			visible = true,
			never_show = { '.DS_Store' },
		},
		follow_current_file = {
			enabled = true,
		},
		use_libuv_file_watcher = true,
	},
	buffers = {
		window = {
			mappings = mappings.buffers.window.default,
		},
	},
	git_status = {
		window = {
			mappings = mappings.git_status.window.default,
		},
	},
	event_handlers = {
		{
			event = 'neo_tree_window_after_open',
			handler = function(args)
				hide_status_column(args.winid)
				pin_window(args.winid)
			end,
		},
		{
			event = 'neo_tree_buffer_enter',
			handler = function()
				hide_status_column(0)
			end,
		},
	},
}

neo_tree.setup(opts)

vim.keymap.set('n', '<Space>f', function()
	neo_tree_command.execute({ reveal = true })
end, { desc = 'Reveal in explorer' })

vim.api.nvim_create_autocmd('FileType', {
	desc = 'Set buftype on neo-tree buffers before LSP servers check them.',
	group = vim.api.nvim_create_augroup('user.plugin.neo_tree.buftype', { clear = true }),
	pattern = 'neo-tree',
	callback = function(event)
		vim.bo[event.buf].buftype = 'nofile'
	end,
})

-- Neo-tree's own `close_if_last_window` checks for changes after the window has closed but before
-- `:q!` discards them, so it opens the file again from disk. Closing the tree first leaves the quit
-- command to handle unsaved changes itself.
vim.api.nvim_create_autocmd('QuitPre', {
	desc = 'Close neo-tree when quitting the last window beside it.',
	group = vim.api.nvim_create_augroup('user.plugin.neo_tree.quit', { clear = true }),
	callback = function()
		local current_window = vim.api.nvim_get_current_win()

		if vim.api.nvim_win_get_config(current_window).relative ~= '' then
			return
		end

		--- @type integer[]
		local other_windows = vim
			.iter(vim.api.nvim_tabpage_list_wins(0))
			:filter(
				--- @param window integer
				--- @return boolean
				function(window)
					return window ~= current_window and vim.api.nvim_win_get_config(window).relative == ''
				end
			)
			:totable()
		local only_neo_tree_left = #other_windows > 0
			and vim.iter(other_windows):all(
				--- @param window integer
				--- @return boolean
				function(window)
					return vim.bo[vim.api.nvim_win_get_buf(window)].filetype == 'neo-tree'
				end
			)

		if only_neo_tree_left then
			for _, window in ipairs(other_windows) do
				vim.api.nvim_win_close(window, false)
			end
		end
	end,
})
