vim.pack.add {
    { src = 'https://github.com/FabijanZulj/blame.nvim' },
    { src = 'https://github.com/lewis6991/gitsigns.nvim' },
    { src = 'https://github.com/sindrets/diffview.nvim' },
    { src = 'https://github.com/tpope/vim-fugitive' },
}

require("blame").setup()
require("gitsigns").setup()
require("diffview").setup()

vim.keymap.set('n', ';', function()
    if vim.bo.filetype == "fugitive" then
        vim.cmd("close")
    else
        vim.cmd("Git!")
    end
end, { desc = 'Show Git status (preview)' })
