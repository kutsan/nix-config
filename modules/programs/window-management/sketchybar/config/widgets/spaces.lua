local components = require('components')
local sketchybar = require('sketchybar')

-- sketchybar tracks spaces in a 32-bit mask and only draws the ones that exist
local max_space_count = 31

---@type layout.Widget
return function(props)
	local pill_segments = components.pill.mount_segmented({
		name = 'spaces',
		position = props.position,
		theme = props.theme,
		segment_count = max_space_count,
	})

	for index, pill_segment in ipairs(pill_segments) do
		local function focus()
			sketchybar.exec(string.format('yabai --message space --focus %d', index))
		end

		---@param is_selected boolean
		local function render(is_selected)
			pill_segment.render({ label = tostring(index), is_selected = is_selected, on_click = focus })
		end

		render(false)

		pill_segment.subscribe({ 'space_change', 'forced' }, function(env)
			render(env.SELECTED == 'true')
		end)
	end
end
