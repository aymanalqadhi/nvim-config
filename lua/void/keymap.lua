--- Key mapping utilities
---@class Void.keymap
local M = {}

---@class VoidMapping : vim.keymap.set.Opts
---@field [1] string
---@field [2] string|function
---@field mode? string|string[]

---@param maps VoidMapping[]
---@param bufnr? integer
function M.set(maps, bufnr)
  for _, map in ipairs(maps) do
    local opts = vim.tbl_extend("force", map, { buffer = bufnr })
    opts[1], opts[2], opts.mode = nil, nil, nil
    vim.keymap.set(map.mode or "n", map[1], map[2], opts)
  end
end

return M
