-- Run the current line or visual selection in place (virtual text), no terminal.
-- Its Rust binary is downloaded/built once by the plugin's own install.sh:
--   sh ~/.local/share/nvim/site/pack/core/opt/sniprun/install.sh
return {
    'michaelb/sniprun',
    config = function()
        local plugin_dir = vim.fn.fnamemodify(vim.api.nvim_get_runtime_file('lua/sniprun.lua', false)[1] or '', ':h:h')
        local binary = plugin_dir .. '/target/release/sniprun'

        require('sniprun').setup({
            -- Makes the SnipLive command and <Plug>SnipLive available; live mode stays off until toggled.
            live_mode_toggle = 'enable',
        })

        local function can_run()
            if vim.fn.executable(binary) == 1 then
                return true
            end
            vim.notify('sniprun is not built: run ' .. plugin_dir .. '/install.sh', vim.log.levels.WARN)
            return false
        end

        vim.keymap.set({ 'n', 'x' }, '<leader>es', function()
            if can_run() then
                vim.api.nvim_feedkeys(vim.keycode('<Plug>SnipRun'), 'm', false)
            end
        end, { desc = 'Run snippet (sniprun)' })
        vim.keymap.set('n', '<leader>el', '<cmd>SnipLive<cr>', { desc = 'Toggle live snippet mode' })
        vim.keymap.set('n', '<leader>ei', '<cmd>SnipInfo<cr>', { desc = 'Sniprun info' })
    end,
}
