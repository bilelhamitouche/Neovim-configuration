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
		--local vue_language_server_path = "/home/bilel/.local/share/pnpm/global/5/node_modules/@vue/language-server"
		local vue_language_server_path =
			"/home/bilel/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/language-server"
		local vue_plugin = {
			name = "@vue/typescript-plugin",
			location = vue_language_server_path,
			languages = { "vue" },
			configNamespace = "typescript",
		}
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
			vtsls = {
				settings = {
					vtsls = {
						tsserver = {
							globalPlugins = {
								vue_plugin,
							},
						},
					},
				},
				filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
			},
			vue_ls = {
				filetypes = { "vue" },
			},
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
				local snacks = require("snacks")
				vim.keymap.set("n", "gd", snacks.picker.lsp_definitions, opts)
				vim.keymap.set("n", "gD", snacks.picker.lsp_declarations, opts)
				vim.keymap.set("n", "gR", snacks.picker.lsp_references, opts)
				vim.keymap.set("n", "gt", snacks.picker.lsp_type_definitions, opts)
				vim.keymap.set("n", "gi", snacks.picker.lsp_implementations, opts)
				vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
				vim.keymap.set("n", "<leader>D", vim.diagnostic.setloclist, opts)
				vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
				vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
			end,
		})
		for server, config in pairs(servers) do
			config.capabilities = capabilities
			vim.lsp.config(server, config)
			vim.lsp.enable(server)
		end
	end,
}
