-- Jump anywhere on screen: `gs` then two letters. `gS` picks a syntax node.
-- (`s` belongs to mini.surround.)
return {
    'folke/flash.nvim',
    config = function()
        require('flash').setup()
        vim.keymap.set({ 'n', 'x', 'o' }, 'gs', function()
            require('flash').jump()
        end, { desc = 'Flash jump' })
        vim.keymap.set({ 'n', 'x', 'o' }, 'gS', function()
            require('flash').treesitter()
        end, { desc = 'Flash syntax node' })
        vim.keymap.set('o', 'r', function()
            require('flash').remote()
        end, { desc = 'Flash remote' })
    end,
}
