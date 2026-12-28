return {
  "danymat/neogen",

  cmd = "Neogen",
  keys = {
    {
      "<M-n>",
      function()
        require("neogen").generate()
      end,
      desc = "neogen: generate annotations",
      mode = { "n", "i" },
    },
  },

  opts = {
    snippet_engine = "nvim",
  },
}
