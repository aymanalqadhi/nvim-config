---@type vim.lsp.Config
return {
  cmd = { "starlark", "--dialect=standard", "--lsp" },
  filetypes = { "copybara" },
  root_markers = { ".git" },
}
