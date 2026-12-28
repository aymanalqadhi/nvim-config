local function builtin(name, opts)
  return function()
    require("telescope.builtin")[name](opts)
  end
end

return {
  "nvim-telescope/telescope.nvim",

  cmd = "Telescope",
  keys = {
    { "<leader>fF", builtin("resume"), desc = "find: resume" },
    { "<leader>ff", builtin("find_files"), desc = "find: files" },
    { "<leader>fb", builtin("buffers"), desc = "find: buffers" },
    { "<leader>fr", builtin("oldfiles"), desc = "find: recent" },
    { "<leader>fa", builtin("autocommands"), desc = "find: auto commands" },
    { "<leader>fd", builtin("diagnostics"), desc = "find: diagnostics" },
    { "<leader>fh", builtin("highlights"), desc = "find: highlights" },
    { "<leader>fm", builtin("marks"), desc = "find: marks" },
    { "<leader>fk", builtin("keymaps"), desc = "find: keymaps" },
    { "<leader>fs", builtin("spell_suggest"), desc = "find: spell suggest" },
    { "<leader>fw", builtin("grep_string"), desc = "find: selected" },
    { "<leader>f/", builtin("current_buffer_fuzzy_find"), desc = "find: buffer fuzzy search" },
    { "<leader>f.", builtin("find_files", { hidden = true }), desc = "find: files (hidden)" },
    {
      "<leader>/",
      function()
        require("telescope-live-grep-args.shortcuts").grep_visual_selection()
      end,
      desc = "find: live grep selection",
      mode = "x",
    },
    {
      "<leader>/",
      function()
        require("telescope").extensions.live_grep_args.live_grep_args()
      end,
      desc = "find: live grep",
    },
    { "<leader>fgf", builtin("git_files"), desc = "find: git files" },
    { "<leader>fgb", builtin("git_branches"), desc = "find: branches" },
    { "<leader>fgc", builtin("git_commits"), desc = "find: commits" },
    { "<leader>fgh", builtin("git_bcommits"), desc = "find: file history" },
    { "<leader>fgs", builtin("git_status"), desc = "find: status" },
    { "<leader>fgS", builtin("git_stash"), desc = "find: stash" },
    { "<leader>:", builtin("command_history"), desc = "find: command history" },
    { '<leader>"', builtin("registers"), desc = "find: registers" },
    { "<leader>?", builtin("help_tags"), desc = "find: help pages" },
  },

  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-live-grep-args.nvim",
    "nvim-telescope/telescope-ui-select.nvim",
    "nvim-mini/mini.icons",
  },

  init = function()
    -- Let the UI extension handle the first select, even before opening a picker.
    local select = vim.ui.select
    vim.ui.select = function(...)
      vim.ui.select = select
      require("lazy").load({ plugins = { "telescope.nvim" } })
      return vim.ui.select(...)
    end
  end,

  config = function()
    local pickers = require("plugins.tooling.telescope.pickers")
    local telescope = require("telescope")
    local actions = require("telescope.actions")
    local lga_actions = require("telescope-live-grep-args.actions")

    telescope.setup({
      defaults = {
        borderchars = pickers.borderchars.perimeter,
        entry_prefix = "   ",
        layout_strategy = "horizontal",
        prompt_prefix = " ❯ ",
        selection_caret = " ",

        path_display = { "truncate" },
        initial_mode = "insert",
        selection_strategy = "reset",
        sorting_strategy = "ascending",
        file_ignore_patterns = { "%.git/", "node_modules/", "target/", "bazel%-[^/]+/" },
        wrap_results = true,

        mappings = {
          i = {
            ["<c-j>"] = actions.cycle_history_next,
            ["<c-k>"] = actions.cycle_history_prev,
          },
          n = { q = actions.close },
        },
      },

      pickers = {
        -- find
        buffers = pickers.dropdown(),
        oldfiles = pickers.dropdown(),
        autocommands = pickers.ivy(),
        diagnostics = pickers.ivy(),
        highlights = pickers.ivy(),
        grep_string = pickers.ivy(),
        marks = pickers.dropdown(),
        keymaps = pickers.dropdown(),
        spell_suggest = pickers.cursor(),

        -- git
        git_branches = pickers.dropdown(),
        git_commits = pickers.dropdown(),
        git_bcommits = pickers.ivy(),
        git_stash = pickers.dropdown(),

        -- misc
        live_grep = pickers.ivy(),
        command_history = pickers.dropdown(),
        registers = pickers.cursor(),
        help_tags = pickers.ivy(),
      },

      extensions = {
        fzf = {},
        live_grep_args = pickers.ivy({
          mappings = {
            i = {
              ["<c-l>"] = lga_actions.quote_prompt(),
              ["<c-i>"] = lga_actions.quote_prompt({ postfix = " --iglob " }),
              ["<c-space>"] = lga_actions.to_fuzzy_refine,
            },
          },
        }),
        ["ui-select"] = {
          pickers.dropdown(),
        },
      },
    })

    -- load extensions
    if not pcall(telescope.load_extension, "fzf") then
      vim.notify(
        "Using Telescope's Lua sorter. Run :Lazy build telescope-fzf-native.nvim for FZF.",
        vim.log.levels.WARN
      )
    end
    telescope.load_extension("live_grep_args")
    telescope.load_extension("ui-select")
  end,
}
