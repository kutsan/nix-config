---@param file string
---@return string[]
local function build_stylua_command(file)
	return {
		'stylua',
		'--search-parent-directories',
		'--respect-ignores',
		'--stdin-filepath',
		file,
		'-',
	}
end

---@param file string
---@return string[]
local function build_oxfmt_command(file)
	return { 'oxfmt', '--stdin-filepath', file }
end

---@param file string
---@param bufnr integer
---@return string[]
local function build_shfmt_command(file, bufnr)
	local options = vim.bo[bufnr]

	-- Any indentation flag makes shfmt ignore `.editorconfig`.
	if not options.expandtab or vim.fs.root(file, '.editorconfig') then
		return { 'shfmt', '--filename', file }
	end

	---@type integer
	local indent = options.shiftwidth > 0 and options.shiftwidth or options.tabstop

	return { 'shfmt', '--filename', file, '--indent', tostring(indent) }
end

---@type table<string, user.formatting.Formatter>
return {
	lua = build_stylua_command,
	javascript = build_oxfmt_command,
	javascriptreact = build_oxfmt_command,
	typescript = build_oxfmt_command,
	typescriptreact = build_oxfmt_command,
	css = build_oxfmt_command,
	html = build_oxfmt_command,
	yaml = build_oxfmt_command,
	json = build_oxfmt_command,
	jsonc = build_oxfmt_command,
	markdown = build_oxfmt_command,
	typst = { 'typstyle' },
	sh = build_shfmt_command,
	bash = build_shfmt_command,
	zsh = build_shfmt_command,
	nu = { 'nufmt', '--stdin' },
	nix = { 'nixfmt', '-' },
}
