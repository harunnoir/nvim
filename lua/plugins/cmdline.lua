
return {
    {
        src = 'rachartier/tiny-cmdline.nvim',
        config = function()
            vim.o.cmdheight = 0
            require('vim._core.ui2').enable({})
        end,
    },
}
