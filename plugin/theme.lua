vim.pack.add({
    {
        src = "https://github.com/rose-pine/neovim",
        name = "rose-pine",
    },
})

require("rose-pine").setup()

vim.o.background = 'dark'
vim.cmd.colorscheme 'rose-pine'
