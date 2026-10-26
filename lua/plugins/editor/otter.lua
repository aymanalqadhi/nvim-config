return {
  "jmbuhr/otter.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  keys = {
    {
      "<leader>lo",
      function()
        if vim.b.otter_enabled then
          require("otter").deactivate()
          vim.b.otter_enabled = nil
        else
          require("otter").activate()
          vim.b.otter_enabled = true
        end
      end,
      mode = { "n" },
      desc = "lsp(otter): toggle otter.nvim",
    },
  },
  opts = {
    buffers = {
      preambles = {},
      postambles = {},
      ignore_pattern = {
        python = "^(%s*[%%!].*)",
      },
    },
    handle_leading_whitespace = true,
    extensions = {},
  },
}
