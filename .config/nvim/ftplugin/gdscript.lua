vim.lsp.start({
      name = "gdscript",
      cmd = vim.lsp.rpc.connect("127.0.0.1", 6005),
      root_dir = vim.fs.root(0, { "project.godot" }),
      filetypes = { "gdscript" },
})

