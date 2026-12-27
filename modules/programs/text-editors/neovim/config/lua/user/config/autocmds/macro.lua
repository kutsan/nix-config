local api = vim.api

---@type integer?
local banner = nil

---@return nil
local function refresh()
	local previous = banner

	banner = nil

	if previous and api.nvim_win_is_valid(previous) then
		api.nvim_win_close(previous, true)
	end

	local register = vim.fn.reg_recording()

	if register == '' then
		return
	end

	local text = string.format(' ● REC @%s ', register)
	local window = api.nvim_get_current_win()
	local buffer = api.nvim_create_buf(false, true)

	vim.bo[buffer].bufhidden = 'wipe'
	api.nvim_buf_set_lines(buffer, 0, -1, false, { text })

	banner = api.nvim_open_win(buffer, false, {
		relative = 'win',
		win = window,
		anchor = 'NE',
		row = 1,
		col = api.nvim_win_get_width(window) - 2,
		width = vim.fn.strdisplaywidth(text),
		height = 1,
		style = 'minimal',
		border = 'none',
		focusable = false,
		zindex = 150,
	})

	vim.wo[banner].winhighlight = 'Normal:MacroRecordingBanner'
end

api.nvim_create_autocmd(
	{ 'RecordingEnter', 'RecordingLeave', 'WinEnter', 'WinResized', 'WinClosed' },
	{
		group = api.nvim_create_augroup('user.macro.recording_banner', { clear = true }),
		---@param args { event: string, match: string }
		callback = function(args)
			if args.event ~= 'WinClosed' or tonumber(args.match) == banner then
				vim.schedule(refresh)
			end
		end,
	}
)
