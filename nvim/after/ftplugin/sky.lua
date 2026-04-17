vim.treesitter.start()

vim.lsp.config('sky-lsp', {
  cmd = { 'sky', 'lsp' },
  filetypes = { 'sky' },
  root_markers = { '.git' },
})
vim.lsp.enable({
  'sky-lsp',
})

vim.bo.formatprg = 'sky fmt -'