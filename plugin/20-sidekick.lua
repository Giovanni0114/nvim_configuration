vim.pack.add({ "https://github.com/folke/sidekick.nvim" })

local opts = {
    cli = {
        mux = {
            backend = "tmux",
            enabled = true,
        },
    },
    nes = {
        enabled = false,
    }
}

require("sidekick").setup(opts)

vim.keymap.set("n", "<leader>av", function() require("sidekick.cli").send({ msg = "{selection}" }) end,
    { desc = "Sidekick Send Selection" })
vim.keymap.set("n", "<leader>at", function() require("sidekick.cli").send({ msg = "{this}" }) end,
    { desc = "Sidekick Send this" })
vim.keymap.set("n", "<leader>af", function() require("sidekick.cli").send({ msg = "{file}" }) end,
    { desc = "Sidekick Send file" })

vim.keymap.set({ "x", "n", "i", "t" }, "<C-/>",
    function() require("sidekick.cli").toggle({ filter = { installed = true } }) end,
    { desc = "Sidekick Toggle CLI" })
