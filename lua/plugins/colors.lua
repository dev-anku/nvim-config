function ColorMyPencils(color)
	color = "vscode" or "habamax"
>>>>>>> 3393690 (resolved)
	vim.cmd.colorscheme(color)

	TransparentBackground()
end

function TransparentBackground()
	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

vim.api.nvim_create_autocmd("User", {
	pattern = "LazyDone",
	callback = function()
		ColorMyPencils()
	end,
})

return {
	{
		"rose-pine/neovim",
		name = "rose-pine",
		config = function()
			require("rose-pine").setup({
				disable_background = false,
				styles = {
					italic = false,
				},
			})
		end,
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	{
		"scottmckendry/cyberdream.nvim",
		lazy = false,
		priority = 1000,
	},
	{ "ellisonleao/gruvbox.nvim", priority = 1000, config = true, opts = ... },
	{
		"mofiqul/vscode.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("vscode").setup({
				style = "dark", -- Options: 'dark' or 'light'
        transparent = true,
				italic_comments = true,
			})
			vim.cmd.colorscheme("vscode")
		end,
	},
}
