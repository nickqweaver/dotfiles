return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false, -- main does not support lazy-loading
		build = ":TSUpdate",
		config = function()
			-- no-op for parsers that are already installed
			require("nvim-treesitter").install({
				"elixir",
				"heex",
				"eex",
				"json",
				"javascript",
				"typescript",
				"tsx",
				"yaml",
				"html",
				"css",
				"prisma",
				"markdown",
				"markdown_inline",
				"svelte",
				"graphql",
				"bash",
				"regex",
				"lua",
				"vim",
				"dockerfile",
				"gitignore",
				"query",
				"vimdoc",
				"c",
				"go",
				"gomod",
				"gosum",
				"gowork",
			})

			-- highlighting and indentation for any filetype that has a parser
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("weave_treesitter", { clear = true }),
				callback = function(args)
					if pcall(vim.treesitter.start, args.buf) then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})

			-- incremental selection, built on Neovim's an/in visual-mode defaults
			local keymap = vim.keymap
			keymap.set("n", "<C-space>", "van", { remap = true, desc = "Start treesitter selection" })
			keymap.set("x", "<C-space>", "an", { remap = true, desc = "Expand treesitter selection" })
			keymap.set("x", "<bs>", "in", { remap = true, desc = "Shrink treesitter selection" })
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
