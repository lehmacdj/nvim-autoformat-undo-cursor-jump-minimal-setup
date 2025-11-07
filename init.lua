-- taken from: https://github.com/neovim/nvim-lspconfig/blob/master/lsp/ruff.lua
vim.lsp.config('ruff', {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
  settings = {},
})
vim.lsp.enable('ruff')
