local missing_annotations = 'incomplete-signature-doc'

---@type vim.lsp.Config
local LspConfig = {
	settings = {
		emmylua = {
			diagnostics = { enables = { missing_annotations } },
		},
	},

	-- lua_ls provides every other feature.
	on_init = function(client)
		client.server_capabilities = {
			textDocumentSync = client.server_capabilities.textDocumentSync,
			diagnosticProvider = client.server_capabilities.diagnosticProvider,
		}
	end,

	handlers = {
		-- The other rules misread annotations that are written for lua_ls.
		['textDocument/diagnostic'] = function(err, result, ctx)
			if result and result.items then
				result.items = vim.tbl_filter(function(diagnostic)
					return diagnostic.code == missing_annotations
				end, result.items)
			end

			return vim.lsp.diagnostic.on_diagnostic(err, result, ctx)
		end,
	},
}

return LspConfig
