local format_buffer = require('user.api.formatting.format_buffer').format_buffer
local formatters = require('user.config.formatting.formatters')

vim.api.nvim_create_autocmd('BufWritePre', {
	desc = 'Format the buffer before it is written.',
	group = vim.api.nvim_create_augroup('user.formatting.format_on_save', { clear = true }),
	---@param args { buf: integer }
	callback = function(args)
		if vim.bo[args.buf].buftype == '' then
			format_buffer({
				bufnr = args.buf,
				formatters = formatters,
				timeout_ms = 500,
				quiet = true,
			})
		end
	end,
})
