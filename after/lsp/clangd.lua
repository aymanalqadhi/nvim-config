---@type vim.lsp.Config
return {
  cmd = {
    "clangd",
    "--log=error",
    "--enable-config",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--header-insertion-decorators",
    "--header-insertion=iwyu",
    "--function-arg-placeholders=0",
    "--pch-storage=memory",
    "--query-driver=/usr/bin/**/clang-*,/usr/local/bin/clang*,/bin/clang,/bin/clang++,/usr/bin/gcc,/usr/bin/g++",
  },
  filetypes = { "c", "cpp" },
  root_markers = {
    ".clangd",
    ".clang-tidy",
    ".clang-format",
    "compile_commands.json",
    "compile_flags.txt",
    "configure.ac",
    "CMakeLists.txt",
    "Makefile",
    ".git",
  },
  capabilities = {
    general = {
      positionEncodings = { "utf-8", "utf-16" },
    },
  },
  init_options = {
    usePlaceholders = true,
    completeUnimported = true,
    clangdFileStatus = true,
  },
}
