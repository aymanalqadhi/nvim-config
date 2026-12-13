return {
  "danymat/neogen",

  opts = {
    snippet_engine = "nvim",
  },

  config = function(_, opts)
    local neogen = require("neogen")
    neogen.setup(opts)

    -- keymaps
    void.keymap.set({
      {
        "<M-n>",
        function()
          neogen.generate()
        end,
        desc = "neogen: generate annotations",
        mode = { "n", "i" },
      },
      {
        "<C-,>",
        function()
          if neogen.jumpable(-1) then
            neogen.jump_prev()
          end
        end,
        desc = "neogen: jump previous completion",
        mode = { "i" },
      },
      {
        "<C-.>",
        function()
          if neogen.jumpable(1) then
            neogen.jump_next()
          end
        end,
        desc = "neogen: jump next completion",
        mode = { "i" },
      },
    })
  end,
}
