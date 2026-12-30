---@diagnostic disable: missing-fields

local ensure_install = {
  "c",
  "cpp",
  "lua",
  "markdown",
  "markdown_inline",
  "rust",
  "toml",
  "vim",
  "vimdoc",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",

    branch = "main",
    lazy = false,

    build = function()
      local ts = require("nvim-treesitter")

      local ok, updated = ts.update():wait(300000)
      if not ok or updated == false then
        error("Could not update Tree-sitter parsers; see :TSLog")
      end

      local installed, ok_ = ts.install(ensure_install):wait(300000)
      if not installed or ok_ then
        error("Could not install Tree-sitter parsers; see :TSLog")
      end
    end,

    config = function()
      local group = void.event.group("treesitter")

      void.event.on("FileType", function(args)
        local ok, parser = pcall(vim.treesitter.get_parser, args.buf)
        if not ok or not parser then
          return
        end

        if not vim.treesitter.highlighter.active[args.buf] then
          vim.treesitter.start(args.buf, parser:lang())
        end

        if vim.treesitter.query.get(parser:lang(), "indents") then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end, { group = group })

      -- extra predicates
      require("vim.treesitter.query").add_predicate("is-mise?", function(_, _, bufnr, _)
        local filepath = vim.fs.normalize(vim.api.nvim_buf_get_name(tonumber(bufnr) or 0))
        local filename = vim.fn.fnamemodify(filepath, ":t")
        return filename:match("^%.?mise.*%.toml$") ~= nil
          or filepath:match("/%.?mise/config%.toml$") ~= nil
          or filepath:match("/%.?mise/config%.local%.toml$") ~= nil
          or filepath:match("/%.?mise/config%.[^/]+%.toml$") ~= nil
          or filepath:match("/%.config/mise/mise%.toml$") ~= nil
          or filepath:match("/%.config/mise/mise%.local%.toml$") ~= nil
          or filepath:match("/%.?mise/conf%.d/[^/]+%.toml$") ~= nil
      end, { force = true, all = false })

      -- extra parsers
      void.event.on("User", function()
        local parsers = require("nvim-treesitter.parsers")

        -- CEL
        parsers.cel = {
          install_info = {
            url = "https://github.com/bufbuild/tree-sitter-cel",
            revision = "fd2e8efaa07e71e46dcc1d5c4c85556a742d8c36",
            queries = "queries",
          },
        }

        -- OpenFGA
        parsers.fga = {
          install_info = {
            url = "https://github.com/matoous/tree-sitter-fga",
            revision = "b17d4593107baea124197bc8a034579c90e9ff12",
            queries = "queries",
          },
        }

        -- pgSQL/plpgSQL
        local path = vim.fn.expand("~/gits/tree-sitter-postgres")
        if vim.uv.fs_stat(path) then
          for _, lang in ipairs({ "postgres", "plpgsql" }) do
            parsers[lang] = { install_info = { path = path, location = lang } }
          end
        end

        -- Freemarker Templates
        parsers.freemarker = {
          install_info = {
            url = "https://github.com/trislu/tree-sitter-freemarker",
            revision = "388c9bb250c200df1db2087fa122e213585d9f0b",
            queries = "queries",
          },
        }
      end, { group = group, pattern = "TSUpdate" })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",

    branch = "main",
    event = "VeryLazy",

    config = function()
      require("nvim-treesitter-textobjects").setup({
        select = {
          lookahead = true,
          selection_modes = {
            ["@variable.inner"] = "v",
            ["@variable.outer"] = "v",
            ["@parameter.inner"] = "v",
            ["@parameter.outer"] = "v",
            ["@function.inner"] = "v",
            ["@function.outer"] = "V",
            ["@class.inner"] = "v",
            ["@class.outer"] = "V",
          },
        },
        move = {
          set_jumps = true,
        },
      })

      -- keymaps
      local ts_select = require("nvim-treesitter-textobjects.select")
      local ts_move = require("nvim-treesitter-textobjects.move")
      local ts_swap = require("nvim-treesitter-textobjects.swap")
      local ts_rm = require("nvim-treesitter-textobjects.repeatable_move")

      local xo = { "x", "o" }
      local nxo = { "n", "x", "o" }
      local objects = { b = "block", t = "class", f = "function", p = "parameter", v = "variable" }

      for key, name in pairs(objects) do
        vim.keymap.set(xo, "a" .. key, function()
          ts_select.select_textobject("@" .. name .. ".outer", "textobjects")
        end, { desc = "ts(select): around " .. name })
        vim.keymap.set(xo, "i" .. key, function()
          ts_select.select_textobject("@" .. name .. ".inner", "textobjects")
        end, { desc = "ts(select): inside " .. name })
      end

      for _, key in ipairs({ "t", "f", "p" }) do
        local name = objects[key]
        vim.keymap.set(nxo, "]" .. key, function()
          ts_move.goto_next_start("@" .. name .. ".outer", "textobjects")
        end, { desc = "ts(move): next " .. name })
        vim.keymap.set(nxo, "[" .. key, function()
          ts_move.goto_previous_start("@" .. name .. ".outer", "textobjects")
        end, { desc = "ts(move): previous " .. name })
      end

      for _, key in ipairs({ "f", "p" }) do
        local name = objects[key]
        vim.keymap.set("n", "<leader>ts" .. key, function()
          ts_swap.swap_next("@" .. name .. ".inner")
        end, { desc = "ts(swap): next " .. name })
        vim.keymap.set("n", "<leader>ts" .. key:upper(), function()
          ts_swap.swap_previous("@" .. name .. ".inner")
        end, { desc = "ts(swap): previous " .. name })
      end

      void.keymap.set({
        -- repeatable moves
        {
          ";",
          ts_rm.repeat_last_move,
          desc = "ts: repeat last move",
          mode = nxo,
        },
        {
          ",",
          ts_rm.repeat_last_move_opposite,
          desc = "ts: repeat last move (inverse)",
          mode = nxo,
        },

        -- find and until
        {
          "f",
          ts_rm.builtin_f_expr,
          desc = "ts: find",
          mode = nxo,
          expr = true,
        },
        {
          "F",
          ts_rm.builtin_F_expr,
          desc = "ts: find (backwards)",
          mode = nxo,
          expr = true,
        },
        {
          "t",
          ts_rm.builtin_t_expr,
          desc = "ts: until",
          mode = nxo,
          expr = true,
        },
        {
          "T",
          ts_rm.builtin_T_expr,
          desc = "ts: until (backwards)",
          mode = nxo,
          expr = true,
        },
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",

    event = "VeryLazy",
    keys = {
      { "<leader>tc", "<cmd>TSContext toggle<cr>", desc = "ts: toggle context" },
    },

    opts = {
      enable = true,
      max_lines = 8,
      -- line_numbers = true,
      multiline_threshold = 2,
      on_attach = function(buf)
        void.keymap.set({
          {
            "<Backspace>",
            function()
              require("treesitter-context").go_to_context(vim.v.count1)
            end,
            desc = "ts: upper context",
          },
        }, buf)
      end,
    },
  },
}
