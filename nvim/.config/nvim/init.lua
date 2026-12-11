-- --- vim.options
-- set global vim options
vim.g.mapleader = " "           -- sets <leader> for the rest of the config
vim.g.maplocalleader = " "      -- sets <localleader> for the r.nvim plugin
vim.o.number = true             -- shows absolute line numbers
vim.o.cursorline = true         -- highlights the current line
vim.o.relativenumber = true     -- shows relative numbers on other lines
vim.o.scrolloff = 5             -- keeps lines visible above/below the cursor
vim.o.linebreak = true          -- wraps long lines at word boundaries, instead of chars
vim.o.clipboard = "unnamedplus" -- uses the system clipboard

-- --- Folding
-- Use Tree-sitter folds where the active language provides fold queries.
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99

-- --- autocmd
-- define a autocmd for highlighting recently copied (yanked) text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("user-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})
-- --- Other modules
require("plugins") -- loads file with plugin-config
require("lsp")     -- loads file with lsp-config
