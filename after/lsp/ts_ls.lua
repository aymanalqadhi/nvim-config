---@type vim.lsp.Config
return {
  -- Use the PATH/Mason executable and inherit project detection and commands from lspconfig.
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = {
    "javascript",
    "javascriptreact",
    "javascript.jsx",
    "typescript",
    "typescriptreact",
    "typescript.tsx",
  },
}
