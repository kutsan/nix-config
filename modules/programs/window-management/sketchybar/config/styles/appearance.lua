---@alias styles.Appearance 'dark' | 'light'

local appearance = {}

---Blocks while it runs, so it is only for startup, before the event loop.
---@return styles.Appearance
function appearance.current()
	-- macOS only sets this key, to `Dark`, while the appearance is dark
	local command = '/usr/bin/defaults read -globalDomain AppleInterfaceStyle 2>/dev/null'
	local pipe = assert(io.popen(command))
	---@type string
	local interface_style = pipe:read('a')

	pipe:close()

	return interface_style:find('Dark', 1, true) and 'dark' or 'light'
end

return appearance
