return {
	-- note: you can lazy load plugins on certain keybinds too with the "keys" property (see :h lazy.nvim)
	{
		"nvim-lua/plenary.nvim",
	}, -- Lua functions that many other plugins depend on
	{
		"EdenEast/nightfox.nvim",
	},
	-- {
	-- 	"LunarVim/bigfile.nvim", -- Could be useful for large files
	-- },
	{ "echasnovski/mini.nvim", version = "*" },
	{
		"tpope/vim-repeat",
		event = { "BufReadPre", "BufNewFile" },
	},
	{
		"folke/trouble.nvim",
    opts={},
		dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Trouble"
	},
	{
		"folke/which-key.nvim", -- displays a popup with possible key bindings of the command you started typing
		event = "VeryLazy",
		init = function()
			vim.o.timeout = true
			vim.o.timeoutlen = 300
		end,
	},
	{
		"axkirillov/unified.nvim",
		opts = {
			file_tree = {
				enabled = true,
				width = 30,
			},
			auto_refresh = true,
			jump_to_first_hunk = true,
		},
		config = function(_, opts)
			require("unified").setup(opts)
			-- unified opens its own file tree; close nvim-tree if it is open.
			vim.api.nvim_create_autocmd("User", {
				pattern = "UnifiedBaseCommitUpdated",
				callback = function()
					local ok, api = pcall(require, "nvim-tree.api")
					if ok and api.tree.is_visible() then
						api.tree.close()
					end
				end,
			})
		end,
	},
	{ "christoomey/vim-tmux-navigator", lazy = false },
	"tpope/vim-fugitive",
	-- makes resolving merge conflicts easy ([x maps to next conflict)
	{
		"rcarriga/cmp-dap",
		event = { "BufReadPre", "BufNewFile" },
	},
	-- markdown preview
	{
		"iamcco/markdown-preview.nvim",
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},
	{
		"tweekmonster/startuptime.vim"
	},
  {
    'ojroques/nvim-osc52',
		config = function()
      require('osc52').setup {
        max_len = 0,
        silent = false,
        trim = false,
        tmux_passthrough = true,
      }
      vim.keymap.set('n', '<leader>c', require('osc52').copy_operator, {expr = true})
      vim.keymap.set('n', '<leader>cc', '<leader>c_', {remap = true})
      vim.keymap.set('v', '<leader>c', require('osc52').copy_visual)
    end
  },
  {
    'stevearc/aerial.nvim',
    dependencies = {
       "nvim-treesitter/nvim-treesitter",
       "nvim-tree/nvim-web-devicons"
     },
    opts = {
          nav = {
            preview = true,
            keymaps = {
              ["<CR>"] = "actions.jump",
              ["<S-Tab>"] = "actions.left",
              ["<Tab>"] = "actions.right",
              ["<C-c>"] = "actions.close",
            }
          }
    },
  },
}
