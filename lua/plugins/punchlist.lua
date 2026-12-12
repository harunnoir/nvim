return {
    'daler/punchlist.nvim',
    config = function()
        -- vim.g.maplocalleader = " " -- set this *before* setup() if you rely on it
        require('punchlist').setup({})
    end,
}
