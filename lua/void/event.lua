---@class Void.event
local M = {}

function M.group(name)
  return vim.api.nvim_create_augroup("void.autocmd." .. name, { clear = true })
end

-- Pass a shared group ID when several handlers belong to the same group.
function M.on(event, callback, opts)
  opts = vim.tbl_extend(
    "error",
    opts or {},
    type(callback) == "string" and { command = callback } or { callback = callback }
  )

  if type(opts.group) == "string" then
    opts.group = M.group(opts.group)
  end

  return vim.api.nvim_create_autocmd(event, opts)
end

return M
