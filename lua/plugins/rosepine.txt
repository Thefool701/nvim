return {
	"rose-pine/neovim",
	name = "rose-pine",
	lazy = false,
	priority = 1000,
	config = function()
		require("rose-pine").setup({
			variant = "moon",
			dark_variant = "moon",
			dim_inactive_windows = false,
			extend_background_behind_borders = true,
			styles = {
				transparency = true,
			},
		})
		vim.cmd("colorscheme rose-pine")
	end,
}
