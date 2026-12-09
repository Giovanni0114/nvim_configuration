vim.pack.add({ 'https://github.com/RaafatTurki/hex.nvim' })

vim.api.nvim_create_user_command('HexAssemble', function()
    require('hex').assemble()
end, { desc = 'HexAssemble' })

vim.api.nvim_create_user_command('HexDump', function()
    require('hex').dump()
end, { desc = 'HexDump' })

vim.api.nvim_create_user_command('Hex', function()
    require('hex').toggle()
end, { desc = 'HexToggle' })
