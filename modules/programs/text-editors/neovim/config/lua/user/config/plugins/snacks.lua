local snacks = require('snacks')

--- Each part lives in `snacks_<name>.lua` next to this file.
local config_parts = {
	'picker',
}

---@class user.SnacksConfigPart
---@field opts snacks.Config
---@field after_setup? fun(snacks: Snacks)

---@type user.SnacksConfigPart[]
local modules = vim
	.iter(config_parts)
	:map(function(config_part)
		return require(string.format('user.config.plugins.snacks_%s', config_part))
	end)
	:totable()

local opts = vim.iter(modules):fold(
	{},
	---@param acc snacks.Config
	---@param module user.SnacksConfigPart
	---@return snacks.Config
	function(acc, module)
		return vim.tbl_deep_extend('force', acc, module.opts)
	end
)

snacks.setup(opts)

vim.iter(modules):each(
	---@param module user.SnacksConfigPart
	function(module)
		if module.after_setup then
			module.after_setup(snacks)
		end
	end
)
