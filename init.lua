vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/folke/lazydev.nvim" },
    { src = "https://github.com/vague-theme/vague.nvim" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    {
      src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
      version = vim.version.range('3')
    },
    -- dependencies of neotree
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
})

-- gui
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.winborder = "rounded"

vim.cmd("colorscheme vague")
vim.opt.signcolumn = "yes:2"

-- leader
vim.g.mapleader = " "

-- lsp and conpletion
require("lazydev").setup({enabled = true})
vim.opt.complete = "o,."
vim.opt.autocomplete = true
vim.opt.completeopt = {"menuone", "noselect", "fuzzy", "popup"}

vim.lsp.enable("lua_ls")
vim.lsp.enable("pyright")

vim.keymap.set('n', '<leader>cd', vim.diagnostic.open_float)

-- gitsigns
require('gitsigns').setup {
    numhl      = true,
    linehl     = true,
}
