return {
  "lewis6991/gitsigns.nvim",

  cmd = "Gitsigns",
  event = { "BufRead", "BufNewFile" },

  opts = {
    signs = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
      topdelete = { text = "" },
      changedelete = { text = "▎" },
      untracked = { text = "▎" },
    },
    signs_staged = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
      topdelete = { text = "" },
      changedelete = { text = "▎" },
    },
    on_attach = function(bufnr)
      local gs = require("gitsigns")

      void.keymap.set({
        -- navigation
        { "]h", "<cmd>Gitsigns nav_hunk next<cr>", desc = "git: next hunk" },
        { "[h", "<cmd>Gitsigns nav_hunk prev<cr>", desc = "git: prev hunk" },

        -- changes
        { "<leader>gs", gs.stage_hunk, desc = "git: stage hunk" },
        { "<leader>gs", ":Gitsigns stage_hunk<cr>", desc = "git: stage selection", mode = "x" },
        { "<leader>gr", gs.reset_hunk, desc = "git: reset hunk" },
        { "<leader>gr", ":Gitsigns reset_hunk<cr>", desc = "git: reset selection", mode = "x" },
        { "<leader>gp", gs.preview_hunk, desc = "git: preview hunk" },
        { "<leader>gS", gs.stage_buffer, desc = "git: stage" },
        { "<leader>gR", gs.reset_buffer, desc = "git: reset" },

        -- diff
        { "<leader>gd", gs.diffthis, desc = "git: diff" },
        { "<leader>gD", "<cmd>Gitsigns diffthis HEAD<cr>", desc = "git: diff against HEAD" },
        { "<leader>gb", gs.blame_line, desc = "git: blame" },

        -- toggles
        { "<leader>gtd", gs.preview_hunk_inline, desc = "git: preview changes inline" },
        { "<leader>gtw", gs.toggle_word_diff, desc = "git: toggle word diff" },
        { "<leader>gtl", gs.toggle_linehl, desc = "git: toggle line highlight" },
        { "<leader>gTL", gs.toggle_numhl, desc = "git: toggle number highlight" },
        { "<leader>gts", gs.toggle_signs, desc = "git: toggle signs" },
      }, bufnr)
    end,
  },
}
