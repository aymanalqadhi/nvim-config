local linters_by_ft = {
  lua = { "selene" },
  sql = { "sqlfluff" },
  bzl = { "buildifier" },
  copybara = { "buildifier" },
  starlark = { "buildifier" },
}

return {
  "mfussenegger/nvim-lint",

  dependencies = { "mason-org/mason.nvim" },

  ft = vim.tbl_keys(linters_by_ft),

  config = function()
    local lint = require("lint")

    -- Respect the project's warning policy.
    lint.linters.buildifier.args = vim
      .iter(lint.linters.buildifier.args)
      :filter(function(a)
        return a ~= "-warnings" and a ~= "all"
      end)
      :totable()

    lint.linters_by_ft = linters_by_ft
    local roots = {
      lua = "selene.toml",
      sql = ".sqlfluff",
      bzl = { "MODULE.bazel", "WORKSPACE.bazel", "WORKSPACE", "BUILD.bazel", "BUILD" },
    }
    void.event.on({ "BufEnter", "BufWritePost" }, function(args)
      local ft = vim.bo[args.buf].filetype
      if not lint.linters_by_ft[ft] or vim.bo[args.buf].buftype ~= "" then
        return
      end

      local cwd = roots[ft] and vim.fs.root(args.buf, roots[ft])
      if ft == "sql" and not cwd then
        return
      end
      vim.api.nvim_buf_call(args.buf, function()
        lint.try_lint(nil, {
          cwd = cwd,
          filter = function(linter)
            return vim.fn.executable(linter.cmd) == 1
          end,
        })
      end)
    end, { group = "lint" })
  end,
}
