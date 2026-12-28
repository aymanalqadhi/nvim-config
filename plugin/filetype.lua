vim.filetype.add({
  extension = {
    bazelrc = "bazelrc",
    cel = "cel",
    fga = "fga",
    ftl = "freemarker",
  },
  filename = {
    -- buf
    ["buf.yaml"] = "buf-config",
    ["buf.gen.yaml"] = "buf-config",
    ["buf.policy.yaml"] = "buf-config",
    ["buf.lock"] = "buf-config",
    -- docker-compose
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
  pattern = {
    -- Gitlab CI
    [".*%.gitlab%-ci%.ya?ml"] = "yaml.gitlab",
    -- Copybara
    [".*%.bara%.sky"] = "copybara",
    -- Bazelrc
    [".*%.bazelrc"] = "bazelrc",
    ["%.bazelrc%..+"] = "bazelrc",
    -- OpenFGA
    [".*%.fga%.ya?ml"] = "yaml.fga",
  },
})

vim.treesitter.language.register("fga", "fga")
vim.treesitter.language.register("cel", "cel")
vim.treesitter.language.register("starlark", { "copybara" })
vim.treesitter.language.register("yaml", { "buf-config" })
