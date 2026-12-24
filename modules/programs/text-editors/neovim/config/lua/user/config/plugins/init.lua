-- Disable unused built-in plugins.
vim.g.loaded_tar = true
vim.g.loaded_zip = true
vim.g.loaded_gzip = true
vim.g.loaded_tarPlugin = true
vim.g.loaded_zipPlugin = true
vim.g.loaded_netrw = true
vim.g.loaded_netrwPlugin = true
vim.g.loaded_tutor_mode_plugin = true
vim.g.loaded_matchit = true
vim.g.loaded_remote_plugins = true

local plugins = {
	-- Completion & Tooling
	{ 'blink_cmp' },
	{ 'conform' },

	-- Git
	{ 'gitsigns' },
	{ 'codediff', requires = { 'mini_icons' } },

	-- Navigation & Buffers
	{ 'bufferline', requires = { 'mini_icons' } },
	{ 'flash' },
	{ 'neo_tree', requires = { 'mini_icons' } },

	-- Search & Replace
	{ 'grug_far' },

	-- Editing & Text Objects
	{ 'mini_surround' },
	{ 'mini_pairs' },

	-- Visual
	{ 'mini_icons' },
	{ 'indent_blankline' },
	{ 'mini_hipatterns' },
	{ 'mini_indentscope' },
	{ 'render_markdown' },
	{ 'snacks' },

	-- AI
	{ 'cursortab' },
}

local plugin_loader = require('user.api.plugins.loader')

-- Load plugins in order, respecting dependencies.
plugin_loader.load(plugins, function(plugin_file_name)
	local plugin_module = string.format('user.config.plugins.%s', plugin_file_name)

	require(plugin_module)
end)
