local mc = require("multicursor-nvim")

mc.setup()

local set = vim.keymap.set
-- Add or skip cursor above/below the main cursor.
set({ "n", "x" }, "<up>"          , function() mc.lineAddCursor(-1)  end, { desc = "New cursor up" })
set({ "n", "x" }, "<down>"        , function() mc.lineAddCursor(1)   end, { desc = "New cursor down" })
set({ "n", "x" }, "<c-s-k>"       , function() mc.lineAddCursor(-1)  end, { desc = "New cursor up" })
set({ "n", "x" }, "<c-s-j>"       , function() mc.lineAddCursor(1)   end, { desc = "New cursor down" })
set({ "n", "x" }, "<leader><up>"  , function() mc.lineSkipCursor(-1) end, { desc = "Multicursor skip line up" })
set({ "n", "x" }, "<leader><down>", function() mc.lineSkipCursor(1)  end, { desc = "Multicursor skip line down" })

-- Add or skip adding a new cursor by matching word/selection
set({ "n", "x" }, "<leader>n", function() mc.matchAddCursor(1) end, { desc = "Cursor on next match" })
set({ "n", "x" }, "<leader>N", function() mc.matchAddCursor(-1) end, { desc = "Cursor on previous match" })
-- set({ "n", "x" }, "<leader>s", function() mc.matchSkipCursor(1) end, { desc = "Skip cursor on next match" })
-- set({ "n", "x" }, "<leader>S", function() mc.matchSkipCursor(-1) end, { desc = "Skip cursor on previous match" })

-- Add and remove cursors with control + left click.
set("n", "<c-leftmouse>", mc.handleMouse)
set("n", "<c-leftdrag>", mc.handleMouseDrag)
set("n", "<c-leftrelease>", mc.handleMouseRelease)

-- Disable and enable cursors.
set({ "n" }, "<c-q>", mc.toggleCursor)

set({ "x" }, "<leader>c", mc.visualToCursors)
set({ "x" }, "<leader>i", mc.insertVisual)
set({ "x" }, "<leader>a", mc.appendVisual)

-- Mappings defined in a keymap layer only apply when there are
-- multiple cursors. This lets you have overlapping mappings.
mc.addKeymapLayer(function(layerSet)
	-- Select a different cursor as the main one.
	   layerSet({ "n", "x" }, "<left>" , mc.prevCursor)
	   layerSet({ "n", "x" }, "<right>", mc.nextCursor)

	   layerSet({ "n", "x" }, "<c-h>"  , mc.prevCursor)
	   layerSet({ "n", "x" }, "<c-l>"  , mc.nextCursor)

	   layerSet({ "n", "x" }, "<c-k>"  , function() mc.lineAddCursor(-1) end)
	   layerSet({ "n", "x" }, "<c-j>"  , function() mc.lineAddCursor(1) end)
	   layerSet({ "n" }, "<leader>A", mc.alignCursors)

	-- Delete the main cursor.
	layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor, { desc = "Delete cursor" })

	-- Enable and clear cursors using escape.
	layerSet("n", "<esc>", function()
		if not mc.cursorsEnabled() then
			mc.enableCursors()
		else
			mc.clearCursors()
		end
	end)
end)

-- Customize how cursors look.
local hl = vim.api.nvim_set_hl
hl(0, "MultiCursorCursor", { reverse = true })
hl(0, "MultiCursorVisual", { link = "Visual" })
hl(0, "MultiCursorSign", { link = "SignColumn" })
hl(0, "MultiCursorMatchPreview", { link = "Search" })
hl(0, "MultiCursorDisabledCursor", { reverse = true })
hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
