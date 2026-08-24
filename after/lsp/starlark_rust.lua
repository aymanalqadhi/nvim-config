---@type vim.lsp.Config
return {
  cmd = { "starlark", "--dialect=standard", "--lsp" },
  filetypes = { "star", "bzl", "BUILD.bazel" },
  root_markers = { "WORKSPACE", "WORKSPACE.bazel", "MODULE.bazel" },
}
