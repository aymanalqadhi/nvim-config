local function get_go_dirs()
  if not vim.g.go_env then
    local cmd = { "go", "env", "GOROOT", "GOMODCACHE" }
    local opt = { text = true, stderr = false }

    vim
      .system(cmd, opt, function(out)
        if out.code == 0 then
          local vars = vim.split(out.stdout, "\n", { plain = true, trimempty = false })
          assert(#vars >= 2, "output must contain two lines")
          vim.g.go_env = {
            std_lib = vim.fs.joinpath(vars[1], "src"),
            mod_cache = vars[2],
          }
        end
      end)
      :wait()
  end

  return vim.g.go_env
end

---@type vim.lsp.Config
return {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork" },
  root_dir = function(bufnr, on_dir)
    local file = vim.api.nvim_buf_get_name(bufnr)
    local dirs = get_go_dirs()
    if dirs and (vim.startswith(file, dirs.mod_cache) or vim.startswith(file, dirs.std_lib)) then
      local clients = vim.lsp.get_clients({ name = "gopls" })
      if #clients > 0 then
        on_dir(clients[#clients].config.root_dir)
        return
      end
    end
    on_dir(vim.fs.root(file, { "go.work", "go.mod" }))
  end or nil,

  settings = {
    gopls = {
      -- fomatting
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
