---@type vim.lsp.Config
return {
  cmd = { "buf", "lsp", "serve" },
  filetypes = { "proto", "buf-config" },
  root_markers = { "buf.yaml" },
}
