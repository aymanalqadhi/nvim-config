---@type vim.lsp.Config
return {
  cmd = { "bazelrc-lsp", "lsp" },
  filetypes = { "bazelrc" },
  root_markers = { "WORKSPACE", "WORKSPACE.bazel", "MODULE.bazel", ".git" },
}
