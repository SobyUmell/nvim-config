return {
	"zbirenbaum/copilot.lua",
	requires = {
		"copilotlsp-nvim/copilot-lsp",
		init = function()
			vim.g.copilot_nes_debounce = 500
		end,
	},
	cmd = "Copilot",
	event = "InsertEnter",
	config = function()
		require("copilot").setup({
			nes = {
				enabled = true,
				keymap = {
					accept_and_goto = "<leader>p",
					accept = false,
					dismiss = "<Esc>",
				},
			},
			panel = {
				auto_refresh = false,
				keymap = {
					accept = "<CR>",
					jump_prev = "[[",
					jump_next = "]]",
					refresh = "gr",
					open = "<M-CR>",
				},
			},
			suggestion = {
				auto_trigger = true,
				keymap = {
					accept = "<M-l>",
					prev = "<M-[>",
					next = "<M-]>",
					dismiss = "<C-]>",
				},
			},
		})
	end,
}
