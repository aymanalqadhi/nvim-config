---@type vim.lsp.Config
return {
  cmd = { "openfga-lsp", "--stdio" },
  filetypes = { "fga" },
  root_markers = { ".git" },
}
