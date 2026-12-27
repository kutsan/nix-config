local command = {}

---Blocks while the command runs, so it is only for startup, before the event loop.
---@param line string
---@return string? output Nothing when the command could not be started.
function command.read_output(line)
	local pipe = io.popen(line)

	if not pipe then
		return nil
	end

	---@type string
	local output = pipe:read('a')

	pipe:close()

	return output
end

return command
