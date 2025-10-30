return {
  {
    'vim-test/vim-test',
    event = 'VeryLazy',
    config = function()
      vim.keymap.set('n', '<leader>tt', '<CMD>TestNearest<CR>', { desc = 'Run test near the cursor' })
      vim.keymap.set('n', '<leader>tT', '<CMD>TestFile<CR>', { desc = 'Run test file (this or last visited)' })
      vim.keymap.set('n', '<leader>ta', '<CMD>TestSuite<CR>', { desc = 'Run the current suite' })
      vim.keymap.set('n', '<leader>tr', '<CMD>TestLast<CR>', { desc = 'Run the last test' })
      vim.keymap.set('n', '<leader>tg', '<CMD>TestVisit<CR>', { desc = 'Visit last test file' })


      -- Each mode can have granual setting
      vim.g['test#strategy'] = {
        nearest = 'neovim_sticky',
        file = 'neovim_sticky',
        suite = 'neovim_sticky',
      }

      vim.g['test#preserve_screen'] = 0
      vim.g['test#neovim_sticky#kill_previous'] = 1
      vim.g['test#neovim_sticky#reopen_window'] = 1
      vim.g['test#neovim_sticky#use_existing'] = 1

      -- Run tests on test file save
      local testgroup = vim.api.nvim_create_augroup('test', {})
      vim.api.nvim_create_autocmd('BufWrite', {
        pattern = '*',
        callback = function()
          if vim.fn['test#exists']() then
            vim.cmd('TestFile')
          end
        end,
        group = testgroup
      })
    end
  }
}
