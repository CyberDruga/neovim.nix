require("camouflage").setup({
	style = "stars", -- 'stars' | 'dotted' | 'text' | 'scramble'
	reveal = { follow_cursor = false },
	yank = { confirm = true, auto_clear_seconds = 30 },
	terminal = { enabled = false }, -- mask KEY=value output in :terminal
	shield = { on_focus_lost = false }, -- cover the editor when it loses focus
	pwned = { auto_check = false }, -- Have I Been Pwned on BufEnter, sends a request
})

vim.keymap.set("n", "<leader>tc", ":CamouflageToggle<CR>", { silent = true, desc = "[t]oggle [c]amouflage" })
