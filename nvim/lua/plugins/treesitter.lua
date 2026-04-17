return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    build = ':TSUpdate',
    lazy = false,
    config = function()
      local function setup_sky()
        require 'nvim-treesitter.parsers'.sky = {
          install_info = {
            url = 'https://github.com/anzellai/tree-sitter-sky',
            queries = 'queries',
          }
        }
      end

      setup_sky()
      vim.api.nvim_create_autocmd('User', {
        pattern = 'TSUpdate',
        callback = setup_sky,
      })

      require 'nvim-treesitter'.setup {}

      -- Setup treesitter as fold method
      vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      vim.opt.foldtext = 'v:lua.vim.treesitter.foldtext()'
      vim.opt.foldmethod = 'expr'
      vim.opt.foldlevel = 16
    end,
  }
}
