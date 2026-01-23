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
      local ts = require('nvim-treesitter')
      ts.setup(opts)

      local installed = ts.get_installed()
      for _, lang in ipairs(opts.ensure_installed) do
        if not vim.tbl_contains(installed, lang) then
          ts.install(lang)
        end
      end

      vim.api.nvim_create_autocmd('FileType', {
        pattern = opts.ensure_installed,
        callback = function()
          -- syntax highlighting, provided by Neovim
          vim.treesitter.start()
          -- folds, provided by Neovim
          vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.wo.foldmethod = 'expr'
          -- indentation, provided by nvim-treesitter
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end
  },

  {
    'stevearc/conform.nvim',
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      notify_on_error = false,
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
      formatters_by_ft = {
        python = { "isort", "black" },
      },
    },
  },

  {
    "williamboman/mason.nvim",
    opts = {},
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig", "hrsh7th/cmp-nvim-lsp" },
    opts = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      return {
        handlers = {
          function(server_name)
            vim.lsp.config(server_name, {
              capabilities = capabilities,
            })
            vim.lsp.enable(server_name)
          end,
        }
      }
    end,
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)

      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
          },
        },
      })
    end
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua-language-server",
        "rust-analyzer",
        "pyright",
        "black",
        "isort",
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
