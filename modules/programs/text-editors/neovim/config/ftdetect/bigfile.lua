local max_size = 1.5 * 1024 * 1024
local max_average_line_length = 1000

vim.filetype.add({
	pattern = {
		['.*'] = {
			--- @param path string
			--- @param buf integer?
			--- @return string?
			function(path, buf)
				if
					not buf
					or not vim.api.nvim_buf_is_loaded(buf)
					or path ~= vim.api.nvim_buf_get_name(buf)
				then
					return
				end

				local size = vim.fn.getfsize(path)
				local line_count = vim.api.nvim_buf_line_count(buf)
				local size_without_newlines = size - line_count

				if
					size > max_size
					or size_without_newlines / line_count > max_average_line_length
				then
					return 'bigfile'
				end
			end,
			{ priority = math.huge },
		},
	},
})
