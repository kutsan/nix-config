vim.api.nvim_create_autocmd('LspAttach', {
	desc = 'Detach LSP clients from big files.',
	group = vim.api.nvim_create_augroup('user.lsp.bigfile', { clear = true }),
	---@param args { buf: integer, data: { client_id: integer } }
	callback = function(args)
		if vim.bo[args.buf].filetype ~= 'bigfile' then
			return
		end

		vim.schedule(function()
			if vim.lsp.buf_is_attached(args.buf, args.data.client_id) then
				vim.lsp.buf_detach_client(args.buf, args.data.client_id)
			end
		end)
	end,
})
