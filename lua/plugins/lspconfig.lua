vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("LspFormatOnSave", { clear = true }),
  callback = function(args)
    -- only format if some client supports it
    for _, c in ipairs(vim.lsp.get_clients({ bufnr = args.buf })) do
      if c.supports_method("textDocument/formatting") then
        vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
        return
      end
    end
  end,
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  pattern = {
    "docker-compose*.yml",
    "docker-compose*.yaml",
    "compose*.yml",
    "compose*.yaml",
  },
  callback = function()
    vim.bo.filetype = "yaml.docker-compose"
  end,
})

vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { silent = true })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { silent = true })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { silent = true })

return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        "c", "lua", "vim", "vimdoc", "query",
        "cuda", "cpp", "cmake",
        "python",
        "yaml", "nginx", "dockerfile"
      },
    },
    config = function(_, opts)
      if opts.ensure_installed and #opts.ensure_installed > 0 then

      end
    end
  },
  {
    "williamboman/mason.nvim",
    opts = {},
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    opts = {},
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua-language-server",
        "rust-analyzer",
        "pyright",
        "nginx-config-formatter",
        "nginx-language-server",
        "docker-compose-language-service",
        "docker-language-server",
        "json-lsp",
        "clangd",
        "clang-format",
      },
      auto_update = true,
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
    },
    config = function(plugin, opts)

    end
  },
}
