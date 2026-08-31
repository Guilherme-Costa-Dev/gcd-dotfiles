require("config.lazy")
require("guilherme.remap")

-- config do tamanho da tabulação
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- mostrar numero de linhas relativo e numero de linhas absoluto
vim.opt.number = true
vim.opt.relativenumber = true

-- formata todos os tipos de arquivos suportados ao salvar
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		vim.lsp.buf.format({ bufnr = args.buf, async = false })
	end,
})
