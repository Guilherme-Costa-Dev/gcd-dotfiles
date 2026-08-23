return {
  {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files)
      vim.keymap.set('n', '<leader>fg', builtin.git_files) 
      vim.keymap.set('n', '<leader>fs', function() builtin.grep_string({ search = vim.fn.input("Grep > ") }) end)
    end
  },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "c", "lua", "vim", "vimdoc", "python", "java", "go", "javascript", "kotlin", "rust"},
        highlight = { enable = true },
      })
    end,
  },

	{
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "pyright", "ts_ls", "gopls", "jdtls", "kotlin_language_server", "rust_analyzer"}, 
      })

      -- No Neovim 0.11, o nvim-lspconfig injeta os padrões automaticamente.
      -- NÃO chame require("lspconfig").
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      local servers = { "lua_ls", "pyright", "ts_ls", "gopls", "jdtls", "kotlin_language_server", "rust_analyzer"}

      for _, lsp in ipairs(servers) do
        vim.lsp.config[lsp] = vim.tbl_deep_extend(
          "force",
          vim.lsp.config[lsp] or {},
          { capabilities = capabilities }
        )
        vim.lsp.enable(lsp)
      end 
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local cmp = require("cmp")

      cmp.setup({
        snippet = {
          expand = function(args)
            vim.snippet.expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          -- O fallback evita que o Tab quebre a indentação normal
          ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            else
              fallback()
            end
          end, { 'i', 's' }),
          ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            else
              fallback()
            end
          end, { 'i', 's' }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
        })
      })
    end,
  },

	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function ()
			require("tokyonight").setup({
        transparent = true, 
			})
			vim.cmd("colorscheme tokyonight-night")
		end,
	},

	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		config = function()
			require("neo-tree").setup({
				close_if_last_window = true,
				window = {
					width = 30,
				},
				filesystem = {
					filtered_items = {
						visible = false, -- arquivos ocultos
					},
				},
			})
		end,
	}, 

	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true, 
	}
}
