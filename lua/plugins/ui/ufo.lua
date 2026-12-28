return {
  "kevinhwang91/nvim-ufo",

  dependencies = { "kevinhwang91/promise-async" },
  event = { "BufRead", "BufNewFile" },

  config = function()
    local ufo = require("ufo")

    ---@diagnostic disable-next-line: missing-fields
    ufo.setup({
      open_fold_hl_timeout = 150,
      preview = {
        win_config = {
          border = { "", "─", "", "", "", "─", "", "" },
          winhighlight = "Normal:Folded",
        },
      },
      provider_selector = function()
        return { "treesitter", "indent" }
      end,
    })

    void.keymap.set({
      { "zR", ufo.openAllFolds, desc = "fold: open all" },
      { "zM", ufo.closeAllFolds, desc = "fold: close all" },
      { "zr", ufo.openFoldsExceptKinds, desc = "fold: open except" },
      { "zm", ufo.closeFoldsWith, desc = "fold: close with" },
      {
        "L",
        function()
          if not ufo.peekFoldedLinesUnderCursor() then
            vim.cmd.normal({ vim.v.count1 .. "L", bang = true })
          end
        end,
        desc = "fold: peek",
      },
    })
  end,
}
