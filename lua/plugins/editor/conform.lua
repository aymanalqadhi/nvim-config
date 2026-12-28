local prettier = { "prettierd", "prettier", stop_after_first = true }

return {
  "stevearc/conform.nvim",

  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = { "n", "v" },
      desc = "conform: format",
    },
    {
      "<leader>cF",
      function()
        require("conform").format({
          formatters = { "injected" },
          timeout_ms = 3000,
        })
      end,
      mode = { "n", "v" },
      desc = "conform: format injected",
    },
    {
      "<leader>ct",
      function()
        vim.g.disable_autoformat = not vim.g.disable_autoformat
        vim.notify("Format on save: " .. (vim.g.disable_autoformat and "off" or "on"))
      end,
      desc = "conform: toggle auto format",
    },
  },

  opts = {
    format_on_save = function(buf)
      if not vim.g.disable_autoformat and not vim.b[buf].disable_autoformat then
        return { timeout_ms = 1000, lsp_format = "fallback" }
      end
    end,
    formatters_by_ft = {
      bzl = { "buildifier" },
      starlark = { "buildifier" },
      copybara = { "buildifier" },
      javascript = prettier,
      javascriptreact = prettier,
      json = prettier,
      jsonc = prettier,
      lua = { "stylua" },
      python = { "isort", "black" },
      sql = { "sqlfluff" },
      typescript = prettier,
      typescriptreact = prettier,
      yaml = { "prettierd", "prettier", "yamlfmt", stop_after_first = true },
    },
    formatters = {
      injected = {
        options = { ignore_errors = true },
      },
      stylua = {
        require_cwd = true,
      },
    },
  },
}
