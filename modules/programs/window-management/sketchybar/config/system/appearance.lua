local command = require('system.command')

---@alias system.Appearance 'dark' | 'light'

local appearance = {}

-- macOS only sets this key, to `Dark`, while the appearance is dark
appearance.read_command = '/usr/bin/defaults read -globalDomain AppleInterfaceStyle 2>/dev/null'

---@param interface_style string
---@return system.Appearance
function appearance.parse(interface_style)
	return interface_style:find('Dark', 1, true) and 'dark' or 'light'
end

---Blocks while it runs, so it is only for startup, before the event loop.
---@return system.Appearance
function appearance.read()
	return appearance.parse(command.read_output(appearance.read_command) or '')
end

return appearance
