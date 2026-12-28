if vim.fn.has("nvim-0.12") == 0 then
  vim.o.loadplugins = false
  error("nvim >= 0.12 is required")
end

-- set leader
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- disable unneeded providers/plugins
vim.g.loaded_matchparen = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.no_man_maps = 1
vim.g.no_markdown_maps = 1

-- set utilities global
-- selene: allow(global_usage)
_G.void = require("void")

-- load plugins
require("plugins").load()
