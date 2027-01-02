local components = require('components')
local system = require('system')

local eye_icon = '􀋭'

---@type layout.Widget
return function(props)
	local pill = components.pill.mount({
		name = 'keep_awake',
		position = props.position,
		theme = props.theme,
		update_freq = 5,
	})

	---@param is_active boolean
	local function render(is_active)
		pill.render(is_active and { icon = eye_icon } or nil)
	end

	pill.subscribe({ 'routine', 'forced' }, function()
		system.keep_awake.read(render)
	end)
end
