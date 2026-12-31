local fzf_lua = require('fzf-lua')
local nix = require('user.nix')

---@type fzf-lua.config.Winopts
local search_winopts = {
	fullscreen = true,
	preview = {
		hidden = false,
	},
}

---@type fzf-lua.Config
local opts = {
	fzf_bin = nix.fzf_path,
	fzf_opts = {
		-- fzf-lua reads this one flag from the shell's `FZF_DEFAULT_OPTS` itself.
		['--history'] = false,
	},
	fzf_colors = true,
	winopts = {
		row = 2,
		col = 0.5,
		width = 80,
		height = 0.4,
		backdrop = false,
		preview = {
			hidden = true,
		},
	},
	keymap = {
		fzf = {
			true,
			['ctrl-j'] = 'ignore',
			['ctrl-k'] = 'ignore',
			['ctrl-q'] = 'select-all+accept',
		},
	},
	actions = {
		files = {
			true,
			['ctrl-r'] = { fn = fzf_lua.actions.toggle_ignore, reuse = true, header = false },
		},
	},
	files = {
		formatter = 'path.filename_first',
	},
	buffers = {
		formatter = 'path.filename_first',
	},
	oldfiles = {
		formatter = 'path.filename_first',
		include_current_session = true,
	},
	grep = {
		hidden = true,
		winopts = search_winopts,
	},
	lsp = {
		winopts = search_winopts,
	},
	diagnostics = {
		winopts = search_winopts,
	},
	ui_select = {},
}

fzf_lua.setup(opts)

local is_mac = vim.fn.has('mac') == 1

vim.keymap.set('n', is_mac and '<D-p>' or '<C-p>', fzf_lua.files, { desc = 'Find files' })
vim.keymap.set('n', is_mac and '<D-S-p>' or '<C-S-p>', fzf_lua.commands, { desc = 'Commands' })
vim.keymap.set('n', 'g/', fzf_lua.live_grep, { desc = 'Grep' })
vim.keymap.set('x', 'g/', fzf_lua.grep_visual, { desc = 'Grep visual selection' })
vim.keymap.set('n', '<Space>b', fzf_lua.buffers, { desc = 'Buffers' })
vim.keymap.set('n', '<Space>o', function()
	fzf_lua.oldfiles({ cwd_only = true })
end, { desc = 'Open recent files in the current directory' })
vim.keymap.set('n', '<Space>h', fzf_lua.helptags, { desc = 'Help pages' })
vim.keymap.set('n', '<Space>d', fzf_lua.diagnostics_workspace, { desc = 'Workspace diagnostics' })
vim.keymap.set('n', '<Space>k', fzf_lua.keymaps, { desc = 'Keymaps' })
vim.keymap.set('n', '<Space>m', fzf_lua.marks, { desc = 'Pick marks' })
vim.keymap.set('n', '<Space>"', fzf_lua.registers, { desc = 'Registers' })
vim.keymap.set('n', '<Space>:', fzf_lua.command_history, { desc = 'Command history' })
vim.keymap.set('n', '<Space>/', fzf_lua.search_history, { desc = 'Search history' })
vim.keymap.set('n', '<Space><Space>', fzf_lua.resume, { desc = 'Resume last picker' })

vim.api.nvim_create_autocmd('LspAttach', {
	desc = 'Set up picker-backed LSP keymaps when an LSP client attaches to a buffer.',
	group = vim.api.nvim_create_augroup('user.plugin.fzf_lua.lsp_keymaps', { clear = true }),
	---@param args { buf: integer }
	callback = function(args)
		---@type { buf: integer, silent: boolean }
		local map_opts = { buf = args.buf, silent = true }

		vim.keymap.set(
			'n',
			'gd',
			fzf_lua.lsp_definitions,
			vim.tbl_extend('force', map_opts, { desc = 'LSP definitions' })
		)
		vim.keymap.set(
			'n',
			'gD',
			fzf_lua.lsp_declarations,
			vim.tbl_extend('force', map_opts, { desc = 'LSP declarations' })
		)
		vim.keymap.set(
			'n',
			'gri',
			fzf_lua.lsp_implementations,
			vim.tbl_extend('force', map_opts, { desc = 'LSP implementations' })
		)
		vim.keymap.set(
			'n',
			'grr',
			fzf_lua.lsp_references,
			vim.tbl_extend('force', map_opts, { nowait = true, desc = 'LSP references' })
		)
		vim.keymap.set(
			'n',
			'grt',
			fzf_lua.lsp_typedefs,
			vim.tbl_extend('force', map_opts, { desc = 'LSP type definitions' })
		)
		vim.keymap.set(
			'n',
			{ 'gs', 'gO' },
			fzf_lua.lsp_document_symbols,
			vim.tbl_extend('force', map_opts, { desc = 'LSP document symbols' })
		)
		vim.keymap.set(
			'n',
			'gS',
			fzf_lua.lsp_live_workspace_symbols,
			vim.tbl_extend('force', map_opts, { desc = 'LSP workspace symbols' })
		)
	end,
})
