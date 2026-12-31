---Lines `first` to `last` of the old text become lines `new_first` to `new_last` of the new
---text. A side without lines ends one line before it starts.
---@class user.formatting.Change
---@field first integer
---@field last integer
---@field new_first integer
---@field new_last integer

---@param hunk [integer, integer, integer, integer]
---@return user.formatting.Change
local function build_change(hunk)
	local start, count, new_start, new_count = unpack(hunk)
	-- The diff reports a side without lines as the line above it.
	---@type integer
	local first = count == 0 and start + 1 or start
	---@type integer
	local new_first = new_count == 0 and new_start + 1 or new_start

	return {
		first = first,
		last = first + count - 1,
		new_first = new_first,
		new_last = new_first + new_count - 1,
	}
end

---@param old_line string
---@param new_line string
---@return integer
local function count_shared_prefix(old_line, new_line)
	---@type integer
	local shortest = math.min(#old_line, #new_line)

	for index = 1, shortest do
		if old_line:byte(index) ~= new_line:byte(index) then
			return index - 1
		end
	end

	return shortest
end

---@param lines string[]
---@param line integer
---@return lsp.Position
local function build_line_end(lines, line)
	return { line = line - 1, character = #lines[line] }
end

---Keeps what the first and last lines share at their start and end, so a cursor there stays on
---its character.
---@param change user.formatting.Change
---@param old_lines string[]
---@param new_lines string[]
---@return lsp.TextEdit
local function build_replacement(change, old_lines, new_lines)
	---@type string
	local old_last = old_lines[change.last]
	---@type string
	local new_last = new_lines[change.new_last]
	---@type integer
	local prefix = count_shared_prefix(old_lines[change.first], new_lines[change.new_first])
	-- On a single line the shared end starts after the shared start, so the two never overlap.
	---@type string
	local old_rest = change.first == change.last and old_last:sub(prefix + 1) or old_last
	---@type string
	local new_rest = change.new_first == change.new_last and new_last:sub(prefix + 1) or new_last
	---@type integer
	local suffix = count_shared_prefix(old_rest:reverse(), new_rest:reverse())
	---@type string
	local text = table.concat(new_lines, '\n', change.new_first, change.new_last)

	return {
		range = {
			start = { line = change.first - 1, character = prefix },
			['end'] = { line = change.last - 1, character = #old_last - suffix },
		},
		newText = text:sub(prefix + 1, #text - suffix),
	}
end

---@param change user.formatting.Change
---@param old_lines string[]
---@param new_lines string[]
---@return lsp.TextEdit
local function build_text_edit(change, old_lines, new_lines)
	---@type boolean
	local has_old_lines = change.first <= change.last
	---@type boolean
	local has_new_lines = change.new_first <= change.new_last
	---@type string
	local text = table.concat(new_lines, '\n', change.new_first, change.new_last)

	if has_old_lines and has_new_lines then
		return build_replacement(change, old_lines, new_lines)
	end

	-- Nothing follows the last line, so whole lines added or removed there take the line break
	-- before them instead of the one after.
	if change.first > 1 and change.last == #old_lines - 1 then
		return {
			range = {
				start = build_line_end(old_lines, change.first - 1),
				['end'] = build_line_end(old_lines, change.last),
			},
			newText = has_new_lines and string.format('\n%s', text) or '',
		}
	end

	---@type lsp.Position
	local line_start = { line = change.first - 1, character = 0 }
	---@type lsp.Position
	local next_line_start = { line = change.last, character = 0 }

	return {
		range = { start = line_start, ['end'] = next_line_start },
		newText = has_new_lines and string.format('%s\n', text) or '',
	}
end

---Edits only the lines that differ, so the cursor, marks and folds elsewhere stay in place.
---@param old_text string
---@param new_text string
---@return lsp.TextEdit[]
local function build_text_edits(old_text, new_text)
	---@type string[]
	local old_lines = vim.split(old_text, '\n', { plain = true })
	---@type string[]
	local new_lines = vim.split(new_text, '\n', { plain = true })
	local hunks = vim.text.diff(old_text, new_text, {
		result_type = 'indices',
		algorithm = 'histogram',
	}) --[[@as [integer, integer, integer, integer][] ]]

	---@param hunk [integer, integer, integer, integer]
	---@return lsp.TextEdit
	local function build_hunk_edit(hunk)
		return build_text_edit(build_change(hunk), old_lines, new_lines)
	end

	return vim.iter(hunks):map(build_hunk_edit):totable()
end

return { build_text_edits = build_text_edits }
