local opt_local = vim.opt_local

opt_local.foldmethod = 'manual'

vim.b.completion = false
vim.b.miniindentscope_disable = true

vim.notify(
	string.format('Big file detected: %s', vim.fn.expand('%:~:.')),
	vim.log.levels.WARN
)
