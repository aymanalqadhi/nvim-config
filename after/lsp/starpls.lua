---@type vim.lsp.Config
return {
  cmd = {
    "starpls",
    "server",
    "--experimental_infer_ctx_attributes",
    "--experimental_use_code_flow_analysis",
    "--experimental_enable_label_completions",
  },
  filetypes = { "bzl" },
  root_markers = { "WORKSPACE", "WORKSPACE.bazel", "MODULE.bazel" },
}
