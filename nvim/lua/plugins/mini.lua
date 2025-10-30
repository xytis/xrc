return {
  {
    'echasnovski/mini.nvim',
    version = '*',
    config = function()
      require('mini.ai').setup({})

      -- Comments add 'gc' text object
      require('mini.comment').setup({})

      -- Enables matching pair insert (->() [->[] ...
      -- require('mini.pairs').setup({})

      require('mini.bracketed').setup({})

      --[[
      -- NOTE(x): I've experimented with this binding, but it is not yet in my
      -- muscle memory. Issue is the order of actions. Should I select first, or should I decide the surround first?
      --]]
      require('mini.surround').setup({
        mappings = {
          add = '<leader>sa',       -- Add surrounding in Normal and Visual modes
          delete = '<leader>sd',    -- Delete surrounding
          find = '<leader>sf',      -- Find surrounding (to the right)
          find_left = '<leader>sF', -- Find surrounding (to the left)
          highlight = '<leader>sh', -- Highlight surrounding
          replace = '<leader>sr',   -- Replace surrounding

          suffix_last = 'l',        -- Suffix to search with "prev" method
          suffix_next = 'n',        -- Suffix to search with "next" method
        },
      })
    end
  }
}
