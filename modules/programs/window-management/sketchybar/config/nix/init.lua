---@class nix.Values
---@field font_family string

---@param table_name string
---@param values table<string, any>
local function error_on_missing_keys(table_name, values)
	for key, value in pairs(values) do
		if type(value) == 'table' then
			error_on_missing_keys(string.format('%s.%s', table_name, key), value)
		end
	end

	setmetatable(values, {
		__index = function(_, key)
			error(string.format('%s has no value named %s.', table_name, key), 2)
		end,
	})
end

---@type nix.Values
local values = require('nix.values')

error_on_missing_keys('nix', values)

return values
