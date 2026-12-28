local severity = vim.diagnostic.severity
local icons = void.config.icons.diagnostics
local signs = {
  [severity.ERROR] = icons.signs.Error,
  [severity.WARN] = icons.signs.Warning,
  [severity.INFO] = icons.signs.Info,
  [severity.HINT] = icons.signs.Hint,
}

vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  virtual_text = {
    spacing = 4,
    source = "if_many",
    prefix = function(diag)
      return signs[diag.severity] or icons.prefix
    end,
  },
  float = {
    source = true,
  },
  severity_sort = true,
  signs = { text = signs },
})
