-- kernel style hints for c
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("CStyle", { clear = true }),
  pattern = "c",
  callback = function()
    vim.opt_local.colorcolumn = "81"

    -- show trailing whitespace in red
    vim.opt_local.list = true
    vim.opt_local.listchars = { tab = "  ", trail = "·", nbsp = "+" }
    vim.opt_local.winhighlight = "Whitespace:DiagnosticError"
  end,
})
