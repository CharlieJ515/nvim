return {
  "ggandor/leap.nvim",
  opts = {
    -- safe_labels = {}
  },
  config = function(_, opts)
    leap = require("leap")
    leap.set_default_mappings()
    leap.opts.safe_labels = {}
    leap.setup(opts)
  end
}
