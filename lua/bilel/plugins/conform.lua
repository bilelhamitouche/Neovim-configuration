return {
	"stevearc/conform.nvim",
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				sh = { "shfmt" },
				lua = { "stylua" },
				kotlin = { "ktfmt" },
				clojure = { "cljfmt" },
				haskell = { "ormolu" },
				json = { "jq" },
				ruby = { "rubocop" },
				python = { "isort", "black" },
				go = { "goimports-reviser", "gofumpt" },
				php = { "pint" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				typescript = { "prettierd" },
				javascript = { "prettierd" },
				markdown = { "prettierd" },
				css = { "prettierd" },
				yaml = { "prettierd" },
				javascriptreact = { "prettierd", "rustywind" },
				typescriptreact = { "prettierd", "rustywind" },
				html = { "prettierd", "rustywind" },
				svelte = { "prettierd", "rustywind" },
				vue = { "prettierd", "rustywind" },
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_format = "fallback",
			},
		})
	end,
}
