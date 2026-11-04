--- Note: If the docker-compose-langserver doesn't startup when entering
--- a `docker-compose.yaml` file, make sure that the filetype is
--- `yaml.docker-compose`. You can set with: `:set filetype=yaml.docker-compose`.

---@type vim.lsp.Config
return {
  cmd = { "docker-compose-langserver", "--stdio" },
  filetypes = { "yaml.docker-compose" },
  root_markers = { "docker-compose.yaml", "docker-compose.yml", "compose.yaml", "compose.yml" },
}
