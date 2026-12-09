vim.pack.add({ 'https://github.com/echasnovski/mini.nvim' })

require('mini.ai').setup { n_lines = 250 }
require('mini.align').setup()
require('mini.statusline').setup()
require("mini.surround").setup({
    custom_surroundings = {
        ["l"] = { output = { left = '[](', right = ')' } },
        ["L"] = { output = { left = '[', right = ']()' } },

        ["b"] = { output = { left = '**', right = '**' } },
        ["i"] = { output = { left = '*', right = '*' } },
        ["s"] = { output = { left = '~', right = '~' } },

        ["C"] = { output = { left = '```\n', right = '\n```' } },
        ["c"] = {
            output = function()
                local lang = MiniSurround.user_input('language for codeblock')
                return { left = '```' .. lang .. '\n', right = '\n```' }
            end
        },

    }
})
