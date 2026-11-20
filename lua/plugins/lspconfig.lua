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
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>f",
        function() require("conform").format({ lsp_format = "fallback" }) end,
        mode = { "n", "v" },
        desc = "Format buffer or selection",
      },
    },
    opts = {
      notify_on_error = false,
      formatters_by_ft = {
        python = { "isort", "black" },
        c = { "clang-format" },
      },
      formatters = {
        ["clang-format"] = {
          -- linux kernel style unless the project has its own .clang-format
          prepend_args = function(_, ctx)
            if vim.fs.find({ ".clang-format", "_clang-format" }, { path = ctx.dirname, upward = true })[1] then
              return {}
            end
            return {
              "--style={BasedOnStyle: LLVM, IndentWidth: 8, ContinuationIndentWidth: 8, UseTab: Always, TabWidth: 8, "
              .. "BreakBeforeBraces: Linux, AllowShortIfStatementsOnASingleLine: false, AllowShortLoopsOnASingleLine: false, "
              .. "AllowShortFunctionsOnASingleLine: None, IndentCaseLabels: false, ColumnLimit: 80}",
            }
          end,
        },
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
    opts = {},
    config = function(_, opts)
      vim.lsp.config("*", {
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
      })

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
          },
        },
      })

      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=never",
          "--completion-style=detailed",
        },
      })

      require("mason-lspconfig").setup(opts)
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
