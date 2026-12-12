-- Keeps the surrounding class or function visible at the top of the window.
return {
    'nvim-treesitter/nvim-treesitter-context',
    config = function()
        local context = require('treesitter-context')
        context.setup({ max_lines = 3 })

        vim.keymap.set('n', '<leader>tc', '<cmd>TSContext toggle<cr>', { desc = 'Toggle code context' })
        vim.keymap.set('n', '[x', function()
            context.go_to_context(vim.v.count1)
        end, { desc = 'Jump to context' })
    end,
}
