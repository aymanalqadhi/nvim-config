-- local glob = vim.fn.globpath

---@diagnostic disable-next-line: unused-function
local function get_starlark_prelude(lang)
  local key = "starlark_prelude." .. lang

  if not vim.g[key] then
    local patt = vim.fs.joinpath("lib", "starlark", lang, "*.sky")
    local libs = vim.api.nvim_get_runtime_file(patt, true)

    vim.g[key] = libs
  end

  return vim.g[key]
end

local function get_starlark_cmd(lang)
  local key = "starlark_cmd." .. lang

  if not vim.g[key] then
    local cmd = {
      "starlark",
      "--dialect=extended",
      "--lsp",
    }

    local prelude = get_starlark_prelude(lang)
    if #prelude > 0 then
      table.insert(cmd, "--prelude")
      for _, lib in ipairs(prelude) do
        table.insert(cmd, lib)
      end
    end

    vim.g[key] = cmd
  end

  return vim.g[key]
end

---@type vim.lsp.Config
return {
  cmd = get_starlark_cmd("copybara"),
  filetypes = { "starlark", "copybara" },
  root_markers = { ".git" },
}
