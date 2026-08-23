return {
	{
		"nvim-treesitter/nvim-treesitter",

		build = ":TSUpdate",

		opts = {
			ensure_installed = {
				"lua",
				"vim",
				"bash",
				"json",
				"yaml",
				"markdown",
				"nix",
			},

			highlight = {
				enable = true,
			},
		},
	},
}
