local sketchybar = require('sketchybar')

local keep_awake = {}

local read_command = 'pgrep -x caffeinate'

---@param on_read fun(is_active: boolean)
function keep_awake.read(on_read)
	sketchybar.exec(read_command, function(_, exit_code)
		on_read(exit_code == 0)
	end)
end

return keep_awake
