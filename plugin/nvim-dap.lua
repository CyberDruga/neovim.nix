if not nixCats("debugger") then
	return
end

local dap = require("dap")
local dapui = require("dapui")

-- NOTE: nixCats: dont use mason on nix. We can already download stuff just fine.

-- Basic debugging keymaps, feel free to change to your liking!
vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Start/Continue" })
vim.keymap.set("n", "<F6>", dap.close, { desc = "Debug: Stop" })
vim.keymap.set("n", "<F8>", dapui.toggle, { desc = "Debug: Toggle UI" })
-- Toggle to see last session result. Without this, you can't see session output in case of unhandled exception.
vim.keymap.set("n", "<F7>", dapui.toggle, { desc = "Debug: See last session result." })

vim.keymap.set("n", "<F1>", dap.step_into, { desc = "Debug: Step Into" })
vim.keymap.set("n", "<F2>", dap.step_over, { desc = "Debug: Step Over" })
vim.keymap.set("n", "<F3>", dap.step_out, { desc = "Debug: Step Out" })
vim.keymap.set("n", "<F4>", dap.run_to_cursor, { desc = "Debug: Run to cursor" })

vim.keymap.set("n", "<leader>bb", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
vim.keymap.set("n", "<leader>br", dap.restart_frame, { desc = "Debug: Restart Frame" })
vim.keymap.set("n", "<leader>bR", dap.restart, { desc = "Debug: Retart" })
vim.keymap.set("n", "<leader>bc", dap.clear_breakpoints, { desc = "Debug: Clear Breakpoints" })
vim.keymap.set("n", "<leader>be", dapui.eval, { desc = "Debug: Evaluate an expression" })

local evalBreak = function()
	dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end

vim.keymap.set("n", "<leader>bB", evalBreak, { desc = "Debug: Set Breakpoint with Condition" })

vim.cmd([[
	nmenu PopUp.Debug:\ Toggle\ breakpoint <cmd>lua require('dap').toggle_breakpoint()<cr>
	nmenu PopUp.Debug:\ Set\ breakpoint\ condition <cmd>lua require('dap').set_breakpoint(vim.fn.input("Breakpoint condition: "))<cr>
]])

-- Dap UI setup
-- For more information, see |:help nvim-dap-ui|
dapui.setup({
	-- Set icons to characters that are more likely to work in every terminal.
	--    Feel free to remove or use ones that you like more! :)
	--    Don't feel like these are good choices.
	icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
	controls = {
		icons = {
			pause = "⏸",
			play = "▶",
			step_into = "⏎",
			step_over = "⏭",
			step_out = "⏮",
			step_back = "b",
			run_last = "▶▶",
			terminate = "⏹",
			disconnect = "⏏",
		},
	},
})

dap.listeners.after.event_initialized["dapui_config"] = dapui.open
dap.listeners.before.event_terminated["dapui_config"] = dapui.close
dap.listeners.before.event_exited["dapui_config"] = dapui.close

-- Install golang specific config
require("dap-go").setup({
	delve = {
		-- On Windows delve must be run attached or it crashes.
		-- See https://github.com/leoluz/nvim-dap-go/blob/main/README.md#configuring
		detached = vim.fn.has("win32") == 0,
	},
})
