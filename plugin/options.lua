-- system integration
vim.opt.mouse = "a"
vim.opt.formatoptions:remove("o")
vim.opt.exrc = true
vim.opt.autoread = true

-- behaviour
vim.opt.inccommand = "split"
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "screen"
vim.opt.undofile = true
vim.opt.undolevels = 10000
vim.opt.shada = { "'10", "<0", "s10", "h" }
vim.opt.timeout = true
vim.opt.timeoutlen = 300
vim.opt.updatetime = 300
vim.opt.whichwrap:append("<>[]hl")

-- editing
vim.opt.confirm = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 4
vim.opt.sidescrolloff = 8
vim.opt.smoothscroll = true
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.shortmess:append({ W = true, I = true, c = true, C = true })
vim.opt.tabstop = 4
vim.opt.shiftround = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = -1 -- follow each filetype's shiftwidth
vim.opt.expandtab = true
vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.spelllang = { "en" }

-- appearance
vim.opt.title = true
vim.opt.termguicolors = true
vim.opt.winblend = 10
vim.opt.pumblend = 10
vim.opt.pumheight = 12
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "80"
vim.opt.cursorline = true
vim.opt.cursorcolumn = true
vim.opt.showmode = false
vim.opt.cmdheight = 1
vim.opt.conceallevel = 3
vim.opt.visualbell = true
vim.opt.fillchars = {
  eob = " ",
  fold = " ",
  foldclose = "",
  foldopen = "",
  foldsep = " ",
  msgsep = "─",
  diff = "╱",
  vert = "▏",
}
vim.opt.list = true
vim.opt.listchars = {
  space = " ",
  trail = "⋅",
  tab = "  ▸",
  -- eol = "¬",
  extends = "❯",
  precedes = "❮",
  nbsp = "␣",
}
