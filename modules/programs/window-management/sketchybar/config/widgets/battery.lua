local components = require('components')
local system = require('system')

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

---@param battery system.Battery
---@return string
local function pick_icon(battery)
	if battery.is_charging then
		return icons.charging
	end

	if battery.percentage < options.empty_below then
		return icons.empty
	end

	if battery.percentage < options.critical_below then
		return icons.low
	end

	return icons.medium
end

---@type layout.Widget
return function(props)
	local pill = components.pill.mount({
		name = 'battery',
		position = props.position,
		theme = props.theme,
		update_freq = 60,
	})

	---@param battery? system.Battery
	local function render(battery)
		if not battery or battery.percentage >= options.visible_below then
			pill.render(nil)

			return
		end

		pill.render({
			icon = pick_icon(battery),
			label = string.format('%d%%', battery.percentage),
			is_highlighted = battery.percentage < options.critical_below and not battery.is_charging,
		})
	end

	pill.subscribe({ 'routine', 'forced', 'power_source_change', 'system_woke' }, function()
		system.battery.read(render)
	end)
end
