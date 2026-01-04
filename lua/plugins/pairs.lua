return {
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
}
