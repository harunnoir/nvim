-- A floating command line plus Neovim's new message UI (ui2). It is off because
-- messages such as the one after :w open in a window that takes the cursor, and
-- it relies on Neovim's private vim._core.ui2, which can change in any nightly.
-- To try it: move this file into lua/plugins/ and restart.
return {
    {
        src = 'rachartier/tiny-cmdline.nvim',
        config = function()
            vim.o.cmdheight = 0
            require('vim._core.ui2').enable({})
        end,
    },
}
