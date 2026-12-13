-- NOTE: custom Lsp command for enabling lsp on buftype=nofile
function Lsp(opts)
	vim.o.buftype = 'help'
	vim.o.filetype = opts.args or ""
	vim.cmd([[lsp enable]])
	vim.o.buftype = 'nofile'
end

-- NOTE: Create a scratch buffer where you can type stuff in and discart it later
function CreateScratchBuffer()
	local bufnr = vim.api.nvim_create_buf(true, true)
	vim.api.nvim_buf_set_name(bufnr, "[scratch]")
	vim.api.nvim_set_current_buf(bufnr)
	vim.api.nvim_buf_create_user_command(bufnr, "Lsp", Lsp, {nargs = 1})
end

vim.keymap.set("n", "<leader><cr>", CreateScratchBuffer, { desc = "Set a cursor on the next equal" })

