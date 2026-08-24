local severity = vim.diagnostic.severity
local icons = void.config.icons.diagnostics

vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  virtual_text = {
    spacing = 4,
    source = "if_many",
    prefix = function(diag)
      for d, icon in pairs(icons.signs) do
        if diag.severity == vim.diagnostic.severity[d:upper()] then
          return icon
        end
      end
      return icons.prefix
    end,
  },
  float = {
    source = true,
  },
  severity_sort = true,
  signs = {
    text = {
      [severity.ERROR] = icons.signs.Error,
      [severity.WARN] = icons.signs.Warning,
      [severity.INFO] = icons.signs.Info,
      [severity.HINT] = icons.signs.Hint,
    },
  },
})
