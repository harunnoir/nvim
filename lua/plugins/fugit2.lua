-- Git UI in floating windows: status and staging, diff, blame, graph, rebase.
-- It needs the libgit2 library. sh/install.sh puts it in your core tools folder (no root);
-- if it is not there the plugin falls back to a system libgit2.
return {
    { src = 'MunifTanjim/nui.nvim' },
    { src = 'nvim-lua/plenary.nvim' },
    { src = 'SuperBo/fugit2.nvim' },

    config = function()
        local lib = vim.fn.glob((vim.g.tools_core or '') .. '/share/libgit2/lib/libgit2.so*', false, true)[1]

        require('fugit2').setup({
            width = 100,
            libgit2_path = lib or 'libgit2',
        })

        vim.keymap.set('n', '<leader>gf', '<cmd>Fugit2<cr>', { desc = 'Fugit2 git UI' })
        vim.keymap.set('n', '<leader>gG', '<cmd>Fugit2Graph<cr>', { desc = 'Fugit2 graph' })
    end,
}
