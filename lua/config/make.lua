vim.opt.makeprg = "make -j" .. vim.uv.available_parallelism()

-- open quickfix after :make if there are errors
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
  group = vim.api.nvim_create_augroup("MakeQuickfix", { clear = true }),
  pattern = "make",
  command = "cwindow",
})

vim.keymap.set("n", "<leader>m", "<cmd>make!<CR>", { desc = "Run make" })
