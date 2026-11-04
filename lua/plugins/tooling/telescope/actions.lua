local M = {}

function M.make_builtin(name, overrides)
  return function(opts)
    if opts and overrides then
      opts = vim.tbl_deep_extend("keep", overrides, opts)
    end

    return require("telescope.builtin")[name](opts or overrides or {})
  end
end

return M
