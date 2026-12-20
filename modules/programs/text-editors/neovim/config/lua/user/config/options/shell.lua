local nix = require('user.nix')
local opt = vim.opt

opt.shell = nix.shell
