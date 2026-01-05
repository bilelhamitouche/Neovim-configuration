return {
	"ibhagwan/fzf-lua",
	dependencies = { "nvim-mini/mini.icons" },
	---@module "fzf-lua"
	---@type fzf-lua.Config|{}
	---@diagnostics disable: missing-fields
	opts = {},
	---@diagnostics enable: missing-fields
	config = function()
		require("fzf-lua").register_ui_select()
	end,
}
