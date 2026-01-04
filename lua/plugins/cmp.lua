return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",

      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },

    opts = function()
      local cmp = require("cmp")

      return {
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        window = {
          -- completion = cmp.config.window.bordered(),
          -- documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item.
          ['<Tab>'] = cmp.mapping.select_next_item(),
          ['<S-Tab>'] = cmp.mapping.select_prev_item(),
        }),
        sources = cmp.config.sources(
          {
            { name = "nvim_lsp" },
            { name = "luasnip" },
          },
          {
            { name = "buffer" },
            {
              name = "path",
              options = {
                trailing_slash = true,
              },
            },
          }
        ),
      }
    end,

    config = function(_, opts)
      local cmp = require("cmp")

      cmp.setup(opts)

      -- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
      -- Set configuration for specific filetype.
      -- [[
      -- cmp.setup.filetype('gitcommit', {
      --   sources = cmp.config.sources({
      --     { name = 'git' },
      --   }, {
      --     { name = 'buffer' },
      --   })
      -- })
      -- require("cmp_git").setup()
      -- ]]

      -- Use buffer source for `/` and `?`
      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = "buffer" },
        },
      })

      -- Use cmdline & path source for ':'
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources(
          {
            { name = "path" },
          },
          {
            { name = "cmdline" },
          }
        ),
        matching = { disallow_symbol_nonprefix_matching = false },
      })
    end,
  },

  {
    "hrsh7th/cmp-nvim-lsp",
    dependencies = {
      "mason-org/mason-lspconfig.nvim",
      "neovim/nvim-lspconfig",
    },
    config = function(_, _)
      local caps = require("cmp_nvim_lsp").default_capabilities()
      -- defaults for all servers
      vim.lsp.config("*", { capabilities = caps })

      -- manual overrides (merged on top of defaults)
      local manual = {
        lua_ls = {
          settings = {
            Lua = {
              completion = { callSnippet = "Both" }, -- show plain + snippet
              diagnostics = { globals = { "vim" } },
              workspace = { checkThirdParty = false },
            },
          },
        },
      }

      local servers = require("mason-lspconfig").get_installed_servers()
      for _, name in ipairs(servers) do
        vim.lsp.config(name, manual[name] or {})
        vim.lsp.enable(name)
      end
    end,
  },

  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "hrsh7th/cmp-cmdline" },

  {
    "L3MON4D3/LuaSnip",
    build = "make install_jsregexp"
  },
  { "saadparwaiz1/cmp_luasnip" },
}
