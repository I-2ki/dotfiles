local root_dir = vim.fs.root(0, {"pyproject.toml","uv.lock",".git"})

vim.lsp.start({
	name = "pyright",
	cmd = { "pyright-langserver", "--stdio" },
	root_dir = root_dir,
	settings = {
		python = {pythonPath = root_dir .. "/.venv/bin/python" },
	},
})

vim.lsp.config('ruff', {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
})

vim.lsp.enable('ruff')

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup('lsp_attach_disable_ruff_hover', { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client == nil then return end
    if client.name == 'ruff' then
      -- Disable hover in favor of Pyright
      client.server_capabilities.hoverProvider = false
    end
  end,
})
