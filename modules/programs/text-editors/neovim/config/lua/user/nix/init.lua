---@param table_name string
---@param values table
---@return table
local function error_on_missing_keys(table_name, values)
	for key, value in pairs(values) do
		if type(value) == 'table' then
			values[key] = error_on_missing_keys(table_name .. '.' .. key, value)
		end
	end

	return setmetatable(values, {
		__index = function(_, key)
			error(table_name .. ' has no value named ' .. tostring(key) .. '.', 2)
		end,
	})
end

return error_on_missing_keys('user.nix', require('user.nix.values'))
