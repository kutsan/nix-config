local build_text_edits = require('user.api.formatting.build_text_edits').build_text_edits

---A command that reads code on stdin and prints it formatted, or a function that builds one.
---@alias user.formatting.Formatter string[] | fun(file: string, bufnr: integer): string[]

---@class user.formatting.FormatBufferOptions
---@field bufnr integer
---@field formatters table<string, user.formatting.Formatter>
---@field timeout_ms? integer Waits this long for the result instead of formatting in the background.
---@field quiet? boolean

---@param failure any
local function report_failure(failure)
	if failure ~= nil then
		vim.notify(tostring(failure), vim.log.levels.WARN)
	end
end

---@param command string[]
---@param result vim.SystemCompleted
---@return string?
local function describe_failure(command, result)
	if result.code == 0 and result.signal == 0 then
		return nil
	end

	---@type string
	local reason = vim.trim(result.stderr):match('[^\n]+')
		or string.format('exit code %d, signal %d', result.code, result.signal)

	return string.format('%s: %s', command[1], reason)
end

---@async
---@param command string[]
---@param bufnr integer
---@return lsp.TextEdit[]
local function request_formatter_edits(command, bufnr)
	---@type string[]
	local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, true)
	---@type string
	local text = string.format('%s\n', table.concat(lines, '\n'))
	local result = vim.async.await(3, vim.system, command, {
		stdin = text,
		text = true,
		-- oxfmt reads its ignore files and nufmt its config from the working directory.
		cwd = vim.fs.root(bufnr, '.git'),
	}) --[[@as vim.SystemCompleted]]
	-- `vim.system` resumes the task where buffers can't be changed.
	vim.async.await(vim.schedule)

	---@type string?
	local failure = describe_failure(command, result)

	if failure then
		error(failure, 0)
	end

	-- A formatter prints nothing for a file it is told to ignore.
	if vim.trim(result.stdout) == '' then
		return {}
	end

	return build_text_edits(text, result.stdout)
end

---@async
---@param client vim.lsp.Client
---@param bufnr integer
---@return lsp.TextEdit[]
local function request_server_edits(client, bufnr)
	---@param callback fun(err?: lsp.ResponseError, edits?: lsp.TextEdit[])
	local function request_formatting(callback)
		client:request(vim.lsp.protocol.Methods.textDocument_formatting, {
			textDocument = vim.lsp.util.make_text_document_params(bufnr),
			options = {
				tabSize = vim.lsp.util.get_effective_tabstop(bufnr),
				insertSpaces = vim.bo[bufnr].expandtab,
			},
		}, callback, bufnr)
	end

	local err, edits = vim.async.await(request_formatting) --[[@as lsp.ResponseError?, lsp.TextEdit[]? ]]

	if err then
		error(string.format('%s: %s', client.name, err.message), 0)
	end

	return edits or {}
end

---@async
---@param command? string[]
---@param client? vim.lsp.Client
---@param bufnr integer
---@return lsp.TextEdit[] edits
---@return lsp.PositionEncodingKind encoding
local function request_edits(command, client, bufnr)
	if command then
		return request_formatter_edits(command, bufnr), 'utf-8'
	end

	if client then
		return request_server_edits(client, bufnr), client.offset_encoding
	end

	error('No formatter or language server for this buffer', 0)
end

---@param formatters table<string, user.formatting.Formatter>
---@param filetype string
---@return user.formatting.Formatter?
local function find_formatter(formatters, filetype)
	-- A filetype such as `yaml.docker-compose` names several at once.
	for _, part in ipairs(vim.split(filetype, '.', { plain = true })) do
		if formatters[part] then
			return formatters[part]
		end
	end
end

---@param opts user.formatting.FormatBufferOptions
---@return string[]?
local function build_command(opts)
	---@type string
	local file = vim.api.nvim_buf_get_name(opts.bufnr)
	---@type string
	local filetype = vim.bo[opts.bufnr].filetype
	---@type user.formatting.Formatter?
	local formatter = file ~= '' and find_formatter(opts.formatters, filetype) or nil

	if type(formatter) == 'function' then
		return formatter(file, opts.bufnr)
	end

	return formatter
end

---@param opts user.formatting.FormatBufferOptions
local function format_buffer(opts)
	---@type string[]?
	local command = build_command(opts)
	---@type vim.lsp.Client?
	local client = vim.lsp.get_clients({
		bufnr = opts.bufnr,
		method = vim.lsp.protocol.Methods.textDocument_formatting,
	})[1]
	---@type integer
	local changedtick = vim.api.nvim_buf_get_changedtick(opts.bufnr)

	---@async
	local function apply_formatting()
		local edits, encoding = request_edits(command, client, opts.bufnr)
		---@type boolean
		local is_unchanged = vim.api.nvim_buf_is_loaded(opts.bufnr)
			and vim.api.nvim_buf_get_changedtick(opts.bufnr) == changedtick

		if is_unchanged then
			vim.lsp.util.apply_text_edits(edits, opts.bufnr, encoding)
		end
	end

	local task = vim.async.run(apply_formatting)

	if not opts.quiet then
		task:on_complete(report_failure)
	end

	if opts.timeout_ms and not task:pwait(opts.timeout_ms) then
		task:close()
	end
end

return { format_buffer = format_buffer }
