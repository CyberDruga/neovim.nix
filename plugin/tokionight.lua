-- Load the colorscheme here.
-- Like many other themes, this one has different styles, and you could load
-- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
vim.cmd.colorscheme("tokyonight-night")

-- You can configure highlights by doing something like:
-- vim.cmd.hi("Comment gui=none")

vim.cmd([[
	highlight Normal guibg=none
	highlight NormalNC guibg=none
	highlight NonText guibg=none
	highlight SignColumn guibg=none
]])
