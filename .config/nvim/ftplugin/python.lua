local root_dir = vim.fs.root(0, {"pyproject.toml","uv.lock",".git"})

vim.lsp.start({
	name = "pyright",
	cmd = { "pyright-langserver", "--stdio" },
	root_dir = root_dir
})

