vim.wo.number = true
vim.opt.clipboard = "unnamedplus"
vim.api.nvim_set_keymap('i', 'jj', '<Esc>', { noremap = true, silent = true })
vim.g.mapleader = " "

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

