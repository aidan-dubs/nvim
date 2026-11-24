return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		branch = "main",
		config = function()
			-- local ensure_installed = {
			-- 	"bash",
			-- 	"lua",
			-- 	"markdown",
			-- 	"markdown_inline",
			-- 	"python",
			-- 	"vimdoc",
			-- 	"vim",
			-- 	"regex",
			-- 	"yaml",
			-- 	"typst",
			-- 	"rust",
			-- 	"latex",
			-- }
			-- require("nvim-treesitter").install(ensure_installed)
		end,
	},

	{
		"nvim-treesitter/nvim-treesitter-context",
	},
}
