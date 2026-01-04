return {
  "neanias/everforest-nvim",
  version = false,
  lazy = false,
  priority = 1000,
  opts = {
    background = "dark",
  },
  config = function(plugin, opts)
    vim.o.background = "dark"
    require("everforest").setup(opts)
    vim.cmd.colorscheme('everforest')
  end,
}

