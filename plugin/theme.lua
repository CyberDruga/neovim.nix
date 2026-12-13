-- Load the colorscheme here.
-- Like many other themes, this one has different styles, and you could load
-- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
-- vim.cmd.colorscheme("tokyonight")

local tokyonight = require("tokyonight")

tokyonight.load({
	transparent = true,
	style = "night",
})

-- enabling better color for comments and linenr, cause I can't read them
vim.cmd.hi([[LineNrAbove guifg=#737aa2 ]])
vim.cmd.hi([[LineNrBelow guifg=#737aa2 ]])
vim.cmd.hi([[Comment     cterm=italic gui=italic guifg=#737aa2 ]])
