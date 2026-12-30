vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/j-hui/fidget.nvim",
	"https://github.com/folke/lazydev.nvim",
})

require("fidget").setup({})

require("lazydev").setup({
	library = {
		{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = {
				globals = { "it", "describe", "before_each", "after_each" },
			},
		},
	},
})

vim.lsp.config("basedpyright", {
	before_init = function(_, config)
		local candidates = {}
		if config.root_dir then
			vim.list_extend(candidates, {
				config.root_dir .. "/.venv/bin/python",
				config.root_dir .. "/venv/bin/python",
			})
		end
		if vim.env.VIRTUAL_ENV then
			table.insert(candidates, vim.env.VIRTUAL_ENV .. "/bin/python")
		end

		for _, python in ipairs(candidates) do
			if vim.fn.executable(python) == 1 then
				config.settings = config.settings or {}
				config.settings.python = config.settings.python or {}
				config.settings.python.pythonPath = python
				return
			end
		end
	end,
})

require("mason").setup()
local runtime_for = {
	gopls = "go",
	ts_ls = "npm",
	eslint = "npm",
	basedpyright = "python3",
	intelephense = "npm",
}

require("mason-lspconfig").setup({
	ensure_installed = require("elliot.runtimes").installable({
		"lua_ls",
		"rust_analyzer",
		"gopls",
		"ts_ls",
		"eslint",
		"basedpyright",
		"intelephense",
	}, runtime_for),
})

vim.diagnostic.config({
	float = {
		focusable = false,
		style = "minimal",
		border = "rounded",
		source = true,
		header = "",
		prefix = "",
	},
})

-- nvim-highlight-colors renders swatches instead
vim.lsp.document_color.enable(false)

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(e)
		vim.lsp.completion.enable(true, e.data.client_id, e.buf, { autotrigger = true })

		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = e.buf, desc = desc })
		end

		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("<leader>vws", vim.lsp.buf.workspace_symbol, "Workspace symbols")
		map("<leader>vd", vim.diagnostic.open_float, "Show diagnostics")
		map("<leader>vca", vim.lsp.buf.code_action, "Code action")
		map("<leader>vrr", vim.lsp.buf.references, "References")
		map("<leader>vrn", vim.lsp.buf.rename, "Rename symbol")
	end,
})
