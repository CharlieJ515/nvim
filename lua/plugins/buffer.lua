return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  opts = {
    options = {
      diagnostics = "nvim_lsp",
      offsets = {
        {
          filetype = "NvimTree",
          text = "File Explorer",
          highlight = "Directory",
          separator = true,
        }
      },
    },
  },
  keys = {
    {
      "<leader>bd",
      function()
        local bufs = vim.fn.getbufinfo({ buflisted = 1 })
        if #bufs <= 1 then
          vim.cmd("enew")
          pcall(vim.cmd, "bd #")
        else
          vim.cmd("bp | bd #")
        end
      end,
      desc = "Close current buffer (keep window)"
    },

    { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other buffers" },
    { "H",          "<cmd>BufferLineCyclePrev<CR>",   desc = "Prev buffer" },
    { "L",          "<cmd>BufferLineCycleNext<CR>",   desc = "Next buffer" },
  },
}
