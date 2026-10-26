vim.filetype.add({
  extension = {
    bazelrc = "bazelrc",
  },
  filename = {
    ["buf.yaml"] = "buf-config",
    ["buf.gen.yaml"] = "buf-config",
    ["buf.policy.yaml"] = "buf-config",
    ["buf.lock"] = "buf-config",
  },
  pattern = {
    [".*%.gitlab%-ci%.ya?ml"] = "yaml.gitlab",
    [".*%.bara.sky"] = "copybara",
    [".*%.bazelrc"] = "bazelrc",
    ["%.bazelrc%.(%w+)"] = "bazelrc",
  },
})

vim.treesitter.language.register("yaml", { "buf-config" })
vim.treesitter.language.register("starlark", { "copybara" })
