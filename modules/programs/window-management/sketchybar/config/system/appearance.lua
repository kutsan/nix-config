local sketchybar = require('sketchybar')

---@alias system.Appearance 'dark' | 'light'

local appearance = {}

-- macOS only sets this key, to `Dark`, while the appearance is dark
local read_command = '/usr/bin/defaults read -globalDomain AppleInterfaceStyle 2>/dev/null'

---@param interface_style string What the read command prints.
---@return system.Appearance
local function parse(interface_style)
	return interface_style:find('Dark', 1, true) and 'dark' or 'light'
end

---@param line string
---@return string? output Nothing when the command could not be started.
local function read_output(line)
	local pipe = io.popen(line)

	if not pipe then
		return nil
	end

	---@type string
	local output = pipe:read('a')

	pipe:close()

	return output
end

---@param on_read fun(appearance?: system.Appearance) Gets nothing when it could not be read.
function appearance.read(on_read)
	-- The command fails while the appearance is light, so its exit code says nothing
	sketchybar.exec(read_command, function(interface_style)
		on_read(type(interface_style) == 'string' and parse(interface_style) or nil)
	end)
end

---Blocks while it runs, so it is only for startup, before the event loop.
---@return system.Appearance
function appearance.read_sync()
	return parse(read_output(read_command) or '')
end

return appearance
