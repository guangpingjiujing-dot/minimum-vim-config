require('vim._core.ui2').enable({
  enable = true
})

vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/pocco81/auto-save.nvim" },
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
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false
vim.opt.guicursor = "n-v-i-t:block"

vim.cmd("colorscheme vague")
vim.opt.signcolumn = "yes:2"

-- leader
vim.g.mapleader = " "

-- system
vim.opt.autoread = true
vim.g.clipboard = "osc52"
vim.opt.clipboard = "unnamedplus"

-- lsp and conpletion
require("lazydev").setup({enabled = true})
vim.opt.complete = "o,."
vim.opt.autocomplete = true
vim.opt.completeopt = {"menuone", "noselect", "fuzzy", "popup"}

vim.lsp.enable("lua_ls")
vim.lsp.enable("pyright")
vim.lsp.enable("tsc")

vim.keymap.set('n', '<leader>cd', vim.diagnostic.open_float)

-- gitsigns
require('gitsigns').setup {
    numhl      = true,
}

-- neotree
vim.keymap.set("n", "<leader>e", "<Cmd>Neotree<CR>")
require("neo-tree").setup({
  filesystem = {
    filtered_items = {
      visible = true
    },
  },
})

-- keymaps
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
vim.keymap.set("t", "<C-[>", "<C-\\><C-n>")

vim.keymap.set({'n'}, '<C-h>', '<C-w>h')
vim.keymap.set({'n'}, '<C-j>', '<C-w>j')
vim.keymap.set({'n'}, '<C-k>', '<C-w>k')
vim.keymap.set({'n'}, '<C-l>', '<C-w>l')
