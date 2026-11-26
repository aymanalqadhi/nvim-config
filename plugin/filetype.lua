vim.filetype.add({
  extension = {
    bazelrc = "bazelrc",
    cel = "cel",
    fga = "fga",
    ftl = "freemarker",
    -- sql = "sql.postgres",
    -- plsql = "sql.plpgsql",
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
    [".*%.bara.sky"] = "copybara",
    -- Bazelrc
    [".*%.bazelrc"] = "bazelrc",
    ["%.bazelrc%.(%w+)"] = "bazelrc",
    -- OpenFGA
    [".*%.fga.ya?ml"] = "yaml.fga",
  },
})

vim.treesitter.language.register("fga", "fga")
vim.treesitter.language.register("cel", "cel")
vim.treesitter.language.register("starlark", { "copybara" })
vim.treesitter.language.register("yaml", { "buf-config" })
-- vim.treesitter.language.register("postgres", { "sql.postgres" })
-- vim.treesitter.language.register("plpgsql", { "sql.plpgsql" })
