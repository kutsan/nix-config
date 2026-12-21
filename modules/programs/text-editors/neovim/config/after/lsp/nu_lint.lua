---@type vim.lsp.Config
local LspConfig = {
	cmd = { 'nu-lint', 'lsp' },
	filetypes = { 'nu' },
	root_markers = { '.git' },
}

return LspConfig
