local running_through_sudo = vim.env.SUDO_USER ~= nil

vim.o.modeline = false -- Ignore modelines in files.
vim.o.confirm = true -- Ask to save instead of failing when leaving a modified buffer.
vim.o.undolevels = 100000 -- Keep up to 100000 changes of undo history.
vim.o.sessionoptions = {
	'buffers', -- Hidden and unloaded buffers.
	'curdir', -- The current directory.
	'folds', -- Open and closed folds and local fold options.
	'help', -- The help window.
	'tabpages', -- All tab pages.
	'winsize', -- Window sizes.
	'terminal', -- Terminal windows.
}

if running_through_sudo then
	vim.o.swapfile = false -- Don't write swap files under sudo.
	vim.o.writebackup = false -- Don't back up a file while overwriting it under sudo.
	vim.o.shada = '' -- Don't save history, marks or jumps under sudo.
else
	vim.o.undofile = true -- Keep undo history after closing a file.
	vim.o.shada = { -- What is kept between sessions.
		'!', -- Global variables with all-uppercase names.
		"'100", -- Marks of the last 100 edited files.
		'<50', -- At most 50 lines of each register.
		's10', -- No item larger than 10 KiB.
		'h', -- Start with search highlighting off.
		'r/tmp/', -- No marks for files under /tmp.
		-- macOS stores /etc as /private/etc, which the default excludes, so exclude only its temporary folders.
		'r/private/tmp/',
		'r/private/var/',
	}
end
