local icons = void.config.icons

return {
  "stevearc/oil.nvim",

  dependencies = {
    "nvim-mini/mini.icons",
    "nvim-telescope/telescope.nvim",
    "akinsho/toggleterm.nvim",
    {
      "malewicz1337/oil-git.nvim",
      opts = {
        show_file_highlights = true,
        show_directory_highlights = true,
        show_ignored_files = true,
        show_branch = true,
        branch_format = void.config.icons.git.Branch .. " %s",
        symbols = {
          file = {
            added = icons.git.Added,
            modified = icons.git.Modified,
            renamed = "",
            deleted = icons.git.Removed,
            copied = icons.kinds.Reference,
            conflict = icons.diagnostics.signs.Error,
            untracked = icons.Question,
            ignored = "",
          },
          directory = {
            added = icons.buffer.NewFile,
            modified = icons.buffer.Modified,
            renamed = "",
            deleted = icons.buffer.Readonly,
            copied = icons.kinds.Reference,
            conflict = icons.diagnostics.signs.Error,
            untracked = icons.Question,
            ignored = "",
          },
        },
      },
    },
  },

  cmd = "Oil",
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "oil: view dir" },
  },

  opts = {
    default_file_explorer = true,
    watch_for_changes = true,
    skip_confirm_for_simple_edits = true,
    view_options = { show_hidden = true },

    use_default_keymaps = false,
    keymaps = {
      ["g?"] = { "actions.show_help", mode = "n" },

      -- toggles
      ["gtt"] = { "actions.toggle_trash", mode = "n" },
      ["gt."] = { "actions.toggle_hidden", mode = "n" },
      ["gtc"] = function()
        local oil = require("oil")
        if not vim.b._oil_columns_hidden then
          oil.set_columns({})
        else
          require("oil").set_columns({ "icon", "size", "mtime" })
        end
        vim.b._oil_columns_hidden = not vim.b._oil_columns_hidden
      end,

      -- actions
      ["<m-q>"] = "actions.close",
      ["<m-p>"] = "actions.preview",
      ["<m-r>"] = "actions.refresh",
      ["<m-s>"] = { "actions.select", opts = { horizontal = true } },
      ["<m-v>"] = { "actions.select", opts = { vertical = true } },
      ["<m-h>"] = "actions.select_split",
      ["<m-t>"] = { "actions.open_terminal", mode = "n" },
      ["gs"] = { "actions.change_sort", mode = "n" },

      -- navigation
      ["<cr>"] = { "actions.select", mode = "n" },
      [">"] = { "actions.select", mode = "n" },
      ["<"] = { "actions.parent", mode = "n" },

      ["<leader>of"] = {
        function()
          require("telescope.builtin").find_files({
            cwd = require("oil").get_current_dir(),
          })
        end,
        mode = "n",
        nowait = true,
        desc = "oil: find files in the current directory",
      },
      ["<leader>o/"] = {
        function()
          require("telescope.builtin").live_grep({
            cwd = require("oil").get_current_dir(),
          })
        end,
        desc = "oil: live grep in the current directory",
      },

      -- terminal
      ["\\"] = {
        function()
          local cwd = require("oil").get_current_dir()
          require("toggleterm.terminal").Terminal
            :new({
              direction = "float",
              display_name = " Oil: " .. cwd,
              dir = cwd,
              close_on_exit = true,
            })
            :open()
        end,
        mode = "n",
        nowait = true,
        desc = "oil: open terminal in current directory",
      },
    },
  },

  config = function(_, opts)
    require("oil").setup(opts)

    -- confirm quit for empty buffers
    void.event.on("BufUnload", function(args)
      if vim.api.nvim_buf_get_name(args.buf) == "" then
        vim.cmd("confirm q")
      end
    end, { pattern = "oil://*" })

    -- close buffers associated with deleted files
    void.event.on("User", function(args)
      if args.data.err or args.data.actions == nil then
        return
      end

      for _, action in ipairs(args.data.actions) do
        if action.entry_type == "file" and action.type == "delete" then
          local file = action.url:sub(7)
          local bufnr = vim.fn.bufnr(file)

          if bufnr ~= -1 then
            vim.api.nvim_buf_delete(bufnr, { force = true })
          end
        end
      end
    end, { pattern = "OilActionsPost" })
  end,

  init = function()
    ---@diagnostic disable-next-line: param-type-mismatch
    if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
      require("lazy").load({ plugins = { "oil.nvim" } })
    end
  end,
}
