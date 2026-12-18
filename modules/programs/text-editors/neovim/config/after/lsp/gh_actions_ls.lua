-- The official server names its command differently from the npm wrapper that lspconfig expects.
---@type vim.lsp.Config
local LspConfig = {
	cmd = { 'actions-languageserver', '--stdio' },
}

return LspConfig
