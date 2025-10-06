return {
	"mason-org/mason-lspconfig.nvim",
	opts = {
		ensure_installed = { "lua_ls" },
	},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	-- NOTE: Just removed prettier here still no node installed yet
	config = function()
		require("mason-tool-installer").setup({
			ensure_installed = {
				"stylua",
			},
		})
	end,
}
