-- uv: Python project and package management. Its keys default to <leader>x,
-- which belongs to the terminal (config/terminal.lua), so they live on <leader>p.
return {
    'benomahony/uv.nvim',
    config = function()
        require('uv').setup({
            picker_integration = true,
            keymaps = {
                prefix = '<leader>p',
                commands = true,
                run_file = true,
                run_selection = true,
                run_function = true,
                venv = true,
                init = true,
                add = true,
                remove = true,
                sync = true,
                sync_all = true,
            },
        })
    end,
}
