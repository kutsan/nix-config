-- Disable unused built-in plugins.
vim.g.loaded_gzip = true
vim.g.loaded_tarPlugin = true
vim.g.loaded_nvim_zip_plugin = true
vim.g.loaded_netrwPlugin = true
vim.g.loaded_nvim_dir_plugin = true
vim.g.loaded_tutor_mode_plugin = true
vim.g.loaded_matchit = true
vim.g.loaded_remote_plugins = true

---@type string[]
local plugins = {
	-- Icons
	'mini_icons',

	-- Completion & Tooling
	'blink_cmp',
	'conform',

	-- Git
	'gitsigns',
	'codediff',

	-- Navigation & Buffers
	'bufferline',
	'flash',
	'neo_tree',

	-- Search & Replace
	'grug_far',

	-- Editing & Text Objects
	'mini_surround',
	'mini_pairs',

	-- Visual
	'indent_blankline',
	'mini_hipatterns',
	'mini_indentscope',
	'render_markdown',
	'snacks',

	-- AI
	'cursortab',
}

vim.iter(plugins):each(function(plugin_name)
	local plugin_module = string.format('user.config.plugins.%s', plugin_name)

	require(plugin_module)
end)
