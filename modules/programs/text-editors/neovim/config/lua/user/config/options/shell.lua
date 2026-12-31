local nix = require('user.nix')
vim.o.shell = nix.shell_path
