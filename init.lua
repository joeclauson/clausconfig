-- Set <space> as the leader key before loading plugins
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Disable netrw in favor of snacks.nvim explorer
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
