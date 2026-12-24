vim.wo.number = true
vim.opt.clipboard = "unnamedplus"
vim.keymap.set("n", "<C-j>", "<C-f>", {})
vim.keymap.set("n", "<C-k>", "<C-b>", {})
vim.g.mapleader = " "

vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })

-- leader + kで英単語の和訳を別ウィンドウにて表示
local function lookup(word)
	local result = vim.fn.system("dict" .. " ".. word) 

	local tmpfile = vim.fn.tempname()
	local f = io.open(tmpfile, 'w')
	f:write(result)
	f:close()

	vim.cmd('tabnew' .. tmpfile)
	vim.bo.bufhidden = 'delete'
end

vim.keymap.set('n', '<Leader>k', function()
	lookup(vim.fn.expand('<cword>'))
end)

-- 補完関係
vim.keymap.set("i", "<C-f>", function()
	if vim.snippet.active({ direction = 1 }) then
		return "<Cmd>lua vim.snippet.jump(1)<CR>"
	end
	if vim.fn.pumvisible() == 1  then
		return "<C-n>"
	end
	return "<C-x><C-o>"
end, { expr = true })

vim.keymap.set("i", "<C-d>", function()
	return vim.fn.pumvisible() == 1 and "<C-p>" or "<C-d>"
end, { expr = true })

vim.keymap.set("i", "<CR>", function()
	return vim.fn.pumvisible() == 1 and "<C-y>" or "<CR>"
end, { expr = true })

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float)

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local buf = args.buf
    local opts = { buffer = buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K",  vim.lsp.buf.hover,      opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references,  opts)
  end,
})

vim.api.nvim_create_autocmd('BufWritePre',{
	buffer = vim.fn.bufnr(),
	callback = function()
		vim.lsp.buf.format({timeout_ms = 3000})
	end,
})

-- LEANツール
-- vim.packがバージョン古くて使えないので一時的にコメントアウト
-- vim.pack.add({ "https://github.com/Julian/lean.nvim" })

vim.g.lean_config = {
	mappings = true,
}

-- Tinymistを裏で起動
--[[
vim.pack.add({
  "https://github.com/chomosuke/typst-preview.nvim",
})

require("typst-preview").setup {}

vim.lsp.config("tinymist", {
	root_markers = { "typst.toml", ".git" },
})

vim.lsp.enable("tinymist")
--]]
