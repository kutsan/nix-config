vim.loader.enable()

---@type string[]
local user_modules = {
	'colorschemes',
	'options',
	'treesitter',
	'plugins',
	'lsp',
	'formatting',
	'autocmds',
	'keymaps',
}

vim.iter(user_modules):each(function(module_name)
	local module_path = string.format('user.config.%s', module_name)
	require(module_path)
end)
