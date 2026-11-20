-- Per-filetype indentation
local grp = vim.api.nvim_create_augroup("PerFiletypeIndent", { clear = true })

local ft_indent = {
  lua        = { shiftwidth = 2, tabstop = 2, expandtab = true },
  javascript = { shiftwidth = 2, tabstop = 2, expandtab = true },
  typescript = { shiftwidth = 2, tabstop = 2, expandtab = true },
  json       = { shiftwidth = 2, tabstop = 2, expandtab = true },
  yaml       = { shiftwidth = 2, tabstop = 2, expandtab = true },
  html       = { shiftwidth = 2, tabstop = 2, expandtab = true },
  css        = { shiftwidth = 2, tabstop = 2, expandtab = true },
  markdown   = { shiftwidth = 2, tabstop = 2, expandtab = true },

  python     = { shiftwidth = 4, tabstop = 4, expandtab = true },
  rust       = { shiftwidth = 4, tabstop = 4, expandtab = true },
  c          = { shiftwidth = 8, tabstop = 8, expandtab = false },
  cpp        = { shiftwidth = 4, tabstop = 4, expandtab = true },
  cuda       = { shiftwidth = 4, tabstop = 4, expandtab = true },

  make       = { shiftwidth = 8, tabstop = 8, expandtab = false },
}

vim.api.nvim_create_autocmd("FileType", {
  group = grp,
  pattern = "*",
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    local o = ft_indent[ft]
    if not o then return end
    for k, v in pairs(o) do
      vim.bo[args.buf][k] = v
    end
  end,
})
