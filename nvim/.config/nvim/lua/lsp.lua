-- Plugins used by this module
vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/stevearc/conform.nvim" },
})

-- --- Tiny diagnostics
-- Plugin that adds a non-intrusive way to view issues that the lsps find
vim.pack.add({ { src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim" } })
require("tiny-inline-diagnostic").setup({})

vim.diagnostic.config({ signs = false }) -- removes warning/error messages in the sign column

-- --- Treesitter
-- Install parsers and enable highlighting wherever a parser is available.
require("nvim-treesitter").install({
	"bash",
	"csv",
	"go",
	"gomod",
	"html",
	"json",
	"latex",
	"lua",
	"markdown",
	"markdown_inline",
	"r",
	"rnoweb",
	"typst",
	"regex",
	"vim",
	"yaml",
	"python",
})

-- --- Conform
-- Formatter plugin that runs the formatters installed above
require("conform").setup({
	format_on_save = {
		lsp_format = "fallback", -- most formatters are built-ins
	},
	formatters_by_ft = {
		lua = { "stylua" },
		r = { "air" },
		sh = { "shfmt" },
		yaml = { "yamlfmt" },
	},
})

-- --- vim.lsp
-- Configure and enable installed language servers
vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = { ".git" },
	settings = { Lua = { diagnostics = { globals = { "vim" } } } }, -- makes the lsp ignore the vim.-functions
})
vim.lsp.config("gopls", {
	cmd = { "gopls" },
	filetypes = { "go", "gomod" },
	root_markers = { ".git" },
})
vim.lsp.config("rumdl", {
	cmd = { "rumdl", "server" },
	filetypes = { "markdown", "quarto" },
	root_markers = { ".git" },
})
vim.lsp.config("superhtml", {
	cmd = { "superhtml", "lsp" },
	filetypes = { "html" },
	root_markers = { ".git" },
})
vim.lsp.config("tinymist", {
	cmd = { "tinymist" },
	filetypes = { "typst" },
	root_markers = { ".git" },
})
vim.lsp.config("tinymist", {
	cmd = { "tinymist" },
	filetypes = { "typst" },
	root_markers = { ".git" },
})
vim.lsp.config("ruff", {
	cmd = { "ruff", "server" },
	filetypes = { "python" },
	root_markers = { ".git" },
})

vim.lsp.enable({
	"lua_ls",
	"gopls",
	"rumdl",
	"superhtml",
	"tinymist",
	"ruff",
})

-- LSP keymap for navigating to definition, mostly used to follow Markdown links
vim.keymap.set("n", "grd", vim.lsp.buf.definition, { desc = "[d]efinition" })
