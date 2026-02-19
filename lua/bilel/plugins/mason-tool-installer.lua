return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	config = function()
		require("mason-tool-installer").setup({
			ensure_installed = {
				"stylua",
				"gofumpt",
				"goimports-reviser",
				"jq",
				"ormolu",
				"rubocop",
				"cljfmt",
				"clang-format",
				"ktfmt",
				"shfmt",
				"black",
				"isort",
				"pint",
				"prettierd",
				"rustywind",
			},
			auto_update = true,
			run_on_start = true,
			start_delay = 3000,
			debounce_hours = 5,
		})
	end,
}
