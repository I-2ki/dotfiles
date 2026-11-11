vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
    },
  },
})

vim.lsp.start({
	name = "rust-lang",
	cmd = { 'rust-analyzer' },
	root_dir = vim.fs.root(0, {"Cargo.toml"}),
})

vim.lsp.enable('rustfmt')
