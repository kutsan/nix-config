---@class user.NixValues
---@field shell_path string
---@field fzf_path string
---@field edit_prediction_model { name: string, url: string, prompt_format: string }

---@param table_name string
---@param values table<string, any>
local function error_on_missing_keys(table_name, values)
	for key, value in pairs(values) do
		if type(value) == 'table' then
			error_on_missing_keys(table_name .. '.' .. key, value)
		end
	end

	setmetatable(values, {
		__index = function(_, key)
			error(table_name .. ' has no value named ' .. tostring(key) .. '.', 2)
		end,
	})
end

---@type user.NixValues
local values = require('user.nix.values')

error_on_missing_keys('user.nix', values)

return values
