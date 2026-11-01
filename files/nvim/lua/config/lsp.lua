vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local opts = { buffer = args.buf, silent = true }

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
	end,
})

local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("basedpyright", {

	capabilities = capabilities,

	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "strict",
			},
		},
	},
})

vim.lsp.config("lua_ls", {
	capabilities = capabilities,
})

vim.lsp.config("nil_ls", {
	capabilities = capabilities,
})
vim.lsp.config("rust_analyzer", {
	capabilities = capabilities,

	settings = {
		["rust-analyzer"] = {
			cargo = {
				allFeatures = true,
			},

			check = {
				command = "clippy",
			},

			procMacro = {
				enable = true,
			},
		},
	},
})

vim.lsp.enable({
	"basedpyright",
	"lua_ls",
	"nil_ls",
	"rust_analyzer",
})
