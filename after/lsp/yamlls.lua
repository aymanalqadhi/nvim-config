---@type vim.lsp.Config
return {
  cmd = { "yaml-language-server", "--stdio" },
  filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.fga" },
  settings = {
    yaml = {
      format = {
        enable = true,
        singleQuote = false,
      },
      completion = true,
      hover = true,
      validate = true,
      schemas = {
        -- llvm/clang
        ["https://www.schemastore.org/clang-format.json"] = ".clang-format",
        ["https://www.schemastore.org/clangd.json"] = ".clangd",
        ["https://www.schemastore.org/clang-tidy.json"] = ".clang-tidy",
        ["https://raw.githubusercontent.com/compose-spec/compose-go/master/schema/compose-spec.json"] = {
          "docker-compose.yml",
          "docker-compose.yaml",
          "compose.yml",
          "compose.yaml",
        },
        ["https://gitlab.com/gitlab-org/gitlab-foss/-/raw/master/app/assets/javascripts/editor/schema/ci.json"] = {
          "*.gitlab-ci.yml",
          "*.gitlab-ci.yaml",
        },
      },
      customTags = {
        "!reference sequence",
      },
    },
    redhat = {
      telemetry = { enabled = false },
    },
  },
}
