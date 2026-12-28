return {
  "p00f/godbolt.nvim",

  cmd = { "Godbolt", "GodboltCompiler" },

  opts = {
    languages = {
      cpp = { compiler = "clang2110", options = { userArguments = "-std=c++23 -O3" } },
      c = { compiler = "cg152", options = { userArguments = "-std=c18 -O3" } },
      rust = { compiler = "r1650", options = {} },
    },
    quickfix = { enable = true, auto_open = true },
  },
}
