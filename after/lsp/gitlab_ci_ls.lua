local cache_dir = vim.fs.joinpath(vim.uv.os_homedir(), ".cache/gitlab-ci-ls/")

---@type vim.lsp.Config
return {
  cmd = { "gitlab-ci-ls" },
  filetypes = { "yaml.gitlab" },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    on_dir(vim.fs.root(fname, { ".git", ".gitlab*" }))
  end,
  init_options = {
    cache_path = cache_dir,
    log_path = cache_dir .. "/log/gitlab-ci-ls.log",
  },
}
