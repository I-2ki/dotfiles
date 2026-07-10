vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    vim.lsp.start({
      name = "pylsp",
      cmd = { "pylsp" },
    })
  end,
})

