local watch_appearance_change = require('events.appearance_change')

local events = {}

function events.watch()
	watch_appearance_change()
end

return events
