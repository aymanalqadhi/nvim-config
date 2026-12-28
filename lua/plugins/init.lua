local M = {}

local function bootstrap()
  local lazypath = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy", "lazy.nvim")
  if not vim.uv.fs_stat(lazypath) then
    local out = vim
      .system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
      }, { text = true })
      :wait()
    if out.code ~= 0 then
      error("Failed to clone lazy.nvim:\n" .. out.stderr)
    end
  end
  vim.opt.rtp:prepend(lazypath)
end

function M.load()
  bootstrap()

  require("lazy").setup({
    spec = {
      { import = "plugins.ui" },
      { import = "plugins.editor" },
      { import = "plugins.tooling" },
      { import = "plugins.lang" },
    },
    performance = {
      rtp = {
        disabled_plugins = {
          "gzip",
          "netrwPlugin",
          "tarPlugin",
          "tohtml",
          "tutor",
          "zipPlugin",
          "2html_plugin",
          "getscript",
          "getscriptPlugin",
          "logipat",
          "netrw",
          "netrwSettings",
          "netrwFileHandlers",
          "tar",
          "rrhelper",
          "vimball",
          "vimballPlugin",
          "zip",
          "rplugin",
          "synmenu",
          "optwin",
          "bugreport",
        },
      },
    },
    install = { colorscheme = { "habamax" } },
    rocks = { enabled = false }, -- all dependencies are managed by lazy.nvim
    checker = { enabled = false },
    change_detection = { enabled = false },
  })
end

return M
