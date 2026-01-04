return {
  {
    'nvim-mini/mini.pairs',
    version = false,
    config = function()
      require("mini.pairs").setup({
        -- Internal mappings for pairs
        mappings = {
          -- For C++/CUDA: Add angle brackets for templates/includes
          ['<'] = { action = 'open', pair = '<>', neigh_pattern = '[^%a\\\\].' },
          ['>'] = { action = 'close', pair = '<>', neigh_pattern = '[^%a\\\\].' },
        },
      })
    end,
  },
  {
    'nvim-mini/mini.surround',
    version = false,
    opts = {
      mappings = {
        add = "<Leader>sa",
        delete = "<Leader>sd",
        replace = "<Leader>sr",
        find = "",
        find_left = "",
        highlight = "",
        update_n_lines = "",
        suffix_last = "",
        suffix_next = "",
      },
    },
  },
}
