return {
  {
    "saghen/blink.cmp",

    dependencies = {
      "rafamadriz/friendly-snippets",
      "saghen/blink.lib",
      {
        "saghen/blink.compat",
        version = "2.*",
        lazy = true,
        opts = {},
      },
    },

    event = "InsertEnter",

    build = function()
      require("blink.cmp").build():pwait()
    end,

    opts = {
      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
        kind_icons = void.config.icons.kinds,
      },

      keymap = {
        preset = "none",

        -- completion
        ["<c-e>"] = { "hide" },
        ["<c-c>"] = { "cancel" },
        ["<c-y>"] = { "select_and_accept" },
        ["<c-p>"] = { "select_prev", "fallback_to_mappings" },
        ["<c-n>"] = { "select_next", "fallback_to_mappings" },
        ["<c-space>"] = { "show", "show_documentation", "hide_documentation" },

        -- snippets
        ["<c-,>"] = { "snippet_backward", "fallback" },
        ["<c-.>"] = { "snippet_forward", "fallback" },

        -- docs
        ["<c-f>"] = { "scroll_documentation_down", "fallback" },
        ["<c-b>"] = { "scroll_documentation_up", "fallback" },
        ["<c-k>"] = { "show_signature", "hide_signature", "fallback" },
      },

      completion = {
        keyword = {
          range = "full",
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500,
        },
        menu = {
          draw = {
            padding = 1,
            columns = {
              { "kind_icon", "sep", "label", gap = 1 },
            },
            components = {
              sep = {
                text = function(_)
                  return ""
                end,
              },
              label = {
                width = { fill = true, max = 120 },
                text = function(ctx)
                  return require("colorful-menu").blink_components_text(ctx)
                end,
                highlight = function(ctx)
                  return require("colorful-menu").blink_components_highlight(ctx)
                end,
              },
              source_name = {
                highlight = "Comment",
              },
            },
          },
        },
        ghost_text = {
          enabled = true,
          show_with_menu = true,
          show_without_menu = true,
          show_with_selection = true,
          show_without_selection = false,
        },
        list = {
          selection = {
            preselect = true,
            auto_insert = true,
          },
        },
      },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        per_filetype = {
          lua = { inherit_defaults = true, "lazydev" },
          sql = { inherit_defaults = true, "dadbod" },
        },
        providers = {
          snippets = {
            opts = {
              friendly_snippets = true,
            },
          },
        },
      },

      fuzzy = {
        -- sorts = {
        --   "score",
        --   "exact",
        --   "kind",
        --   "sort_text",
        --   "label",
        -- },
      },

      signature = { enabled = true },
    },

    opts_extend = {
      "sources.completion.enabled_providers",
      "sources.default",
    },
  },
  {
    "xzbdmw/colorful-menu.nvim",
    lazy = true,
    opts = {},
  },
}
