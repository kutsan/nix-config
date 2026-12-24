local set_ratio = ya.sync(function(_, parent, current, preview)
	rt.mgr.ratio = { parent, current, preview }

	ya.emit('app:resize', {})
end)

---@param job { args: (string|number)[] }
local function entry(_, job)
	set_ratio(tonumber(job.args[1]), tonumber(job.args[2]), tonumber(job.args[3]))
end

return { entry = entry }
