-- Twilight: dim everything except the code around the cursor.
return {
    'folke/twilight.nvim',
    config = function()
        require('twilight').setup({})

        vim.keymap.set('n', '<leader>tt', '<cmd>Twilight<cr>', { desc = 'Toggle Twilight dimming' })
    end,
}
