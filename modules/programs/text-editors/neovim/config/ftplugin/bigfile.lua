vim.wo[0][0].foldmethod = 'manual'

vim.b.completion = false
vim.b.miniindentscope_disable = true

vim.notify(string.format('Big file detected: %s', vim.fn.expand('%:~:.')), vim.log.levels.WARN)
