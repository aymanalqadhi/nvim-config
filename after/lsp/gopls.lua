---@type vim.lsp.Config
return {
  settings = {
    gopls = {
      -- formatting
      gofumpt = true,

      -- ui
      semanticTokens = true,
      codelenses = {
        gc_details = false,
        generate = true,
        regenerate_cgo = true,
        run_govulncheck = true,
        test = true,
        tidy = true,
        upgrade_dependency = true,
        vendor = true,
      },

      -- completion
      usePlaceholders = true,
      completeUnimported = true,

      -- diagnostics
      analyses = {
        ST1000 = false,
        appendclipped = true,
        fieldalignment = false,
        nonewvars = true,
        slicesdelete = true,
        undeclaredname = true,
        unreachable = true,
      },
      staticcheck = true,

      -- inlay hints
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
}
