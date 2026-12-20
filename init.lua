vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.winborder = "rounded"

vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/folke/lazydev.nvim" },
})

require("lazydev").setup({enabled = true})

vim.opt.complete = "o,."
vim.opt.autocomplete = true
vim.opt.completeopt = {"menuone", "noselect", "popup"}

vim.lsp.enable("lua_ls")
