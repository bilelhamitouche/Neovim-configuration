return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{
			"folke/lazydev.nvim",
			ft = "lua",
			opts = {
				library = {
					{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				},
			},
		},
	},
	config = function()
		local servers = {
			angularls = {},
			astro = {},
			bashls = {},
			clojure_lsp = {},
			clangd = {},
			cssls = {},
			dockerls = {},
			elixirls = {},
			emmet_ls = {},
			gopls = {},
			graphql = {},
			hls = {},
			html = {},
			intelephense = {},
			jdtls = {},
			jsonls = {},
			kotlin_language_server = {},
			laravel_ls = {},
			lua_ls = {},
			marksman = {},
			ocamllsp = {},
			prismals = {},
			pyright = {},
			ruby_lsp = {},
			rust_analyzer = {},
			sqls = {},
			svelte = {},
			tailwindcss = {},
			vimls = {},
			vtsls = {},
			vue_ls = {},
			yamlls = {},
			zls = {},
		}
		local capabilities = require("cmp_nvim_lsp").default_capabilities()
		vim.diagnostic.config({
			virtual_text = true,
		})
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				local opts = { buffer = ev.buf, silent = true }
				vim.keymap.set("n", "gd", ":FzfLua lsp_definitions<cr>", opts)
				vim.keymap.set("n", "gD", ":FzfLua lsp_declarations<cr>", opts)
				vim.keymap.set("n", "gR", ":FzfLua lsp_references<cr>", opts)
				vim.keymap.set("n", "gt", ":FzfLua lsp_typedefs<cr>", opts)
				vim.keymap.set("n", "gi", ":FzfLua lsp_implementations<cr>", opts)
				vim.keymap.set("n", "<leader>ca", ":FzfLua lsp_code_actions<cr>", opts)
				vim.keymap.set("n", "<leader>D", ":FzfLua lsp_document_diagnostics<cr>", opts)
				vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
				vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
			end,
		})
		for server, config in pairs(servers) do
			config.capabilities = capabilities
			vim.lsp.config(server, config)
		end
	end,
}
