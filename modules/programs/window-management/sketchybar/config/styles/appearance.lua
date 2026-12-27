---@alias styles.Appearance 'dark' | 'light'

local appearance = {}

-- macOS only sets this key, to `Dark`, while the appearance is dark
appearance.read_command = '/usr/bin/defaults read -globalDomain AppleInterfaceStyle 2>/dev/null'

---@param interface_style string
---@return styles.Appearance
function appearance.parse(interface_style)
	return interface_style:find('Dark', 1, true) and 'dark' or 'light'
end

---Blocks while it runs, so it is only for startup, before the event loop.
---@return styles.Appearance
function appearance.current()
	local pipe = assert(io.popen(appearance.read_command))
	---@type string
	local interface_style = pipe:read('a')

	pipe:close()

	return appearance.parse(interface_style)
end

return appearance
