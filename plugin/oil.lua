require("oil").setup({
	-- buf_options = {
	-- 	buflisted = true,
	-- },
	columns = {
		"icon",
		"permissions",
		"size",
	},
	keymaps = {
		["q"] = { "actions.close", mode = "n" },
		["<leader>cd"] = { "actions.cd", mode = "n" },
		["<C-s>"] = false,
		["<C-h>"] = false,
		["<C-t>"] = false,
	},
	skip_confirm_for_simple_edits = true,
})

-- INFO:
-- this enables oil when you open neovim, but it's honestly not useful
-- vim.api.nvim_create_autocmd("VimEnter", {
-- 	nested = true,
-- 	callback = function()
-- 		if vim.api.nvim_buf_get_name(0) == "" and vim.fn.argc() == 0 then
-- 			require("oil").open()
-- 		end
-- 	end,
-- })

vim.keymap.set("n", "-", "<CMD>Oil --float<CR>", { desc = "Open parent directory" })
