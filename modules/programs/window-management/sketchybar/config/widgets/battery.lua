local components = require('components')
local sbar = require('sketchybar')

local options = {
	visible_below = 60,
	critical_below = 40,
	empty_below = 20,
}

local icons = {
	charging = '􀋦',
	medium = '􀺶',
	low = '􀛩',
	empty = '􀛪',
}

---@param percentage integer
---@param is_charging boolean
---@return string
local function pick_icon(percentage, is_charging)
	if is_charging then
		return icons.charging
	end

	if percentage < options.empty_below then
		return icons.empty
	end

	if percentage < options.critical_below then
		return icons.low
	end

	return icons.medium
end

---@param report string
---@return components.PillContent?
local function describe_battery(report)
	local percentage = math.tointeger(tonumber(report:match('(%d+)%%')))

	if not percentage or percentage >= options.visible_below then
		return nil
	end

	local is_charging = report:find('AC Power', 1, true) ~= nil

	return {
		icon = pick_icon(percentage, is_charging),
		label = percentage .. '%',
		is_highlighted = percentage < options.critical_below and not is_charging,
	}
end

---@type layout.Widget
return function(placement)
	local item = components.pill.add({
		name = 'battery',
		position = placement.position,
		display = placement.display,
		update_freq = 60,
		has_icon = true,
		has_margin = true,
	})

	---@param output string | table
	---@param exit_code integer
	local function draw(output, exit_code)
		local content = exit_code == 0 and type(output) == 'string' and describe_battery(output) or nil

		item:set(components.pill.build_properties(content))
	end

	item:subscribe({ 'routine', 'forced', 'power_source_change', 'system_woke' }, function()
		sbar.exec('pmset -g batt', draw)
	end)
end
