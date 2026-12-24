-- Run the current file or a detected project in a floating terminal.
-- The one-key <leader>r in after/plugin/run.lua stays; these live on <leader>e.
return {
    'CRAG666/code_runner.nvim',
    config = function()
        local cxx = vim.fn.executable('g++-latest') == 1 and 'g++-latest -std=c++23' or 'c++'

        require('code_runner').setup({
            mode = 'float',
            float = { border = 'rounded' },
            filetype = {
                c = {
                    'cd $dir &&',
                    'cc -Wall -Wextra -Werror $fileName',
                    '-o /tmp/$fileNameWithoutExt &&',
                    '/tmp/$fileNameWithoutExt',
                },
                cpp = {
                    'cd $dir &&',
                    cxx .. ' -Wall -Wextra -Werror $fileName',
                    '-o /tmp/$fileNameWithoutExt &&',
                    '/tmp/$fileNameWithoutExt',
                },
                python = 'cd $dir && python3 -u $fileName',
                lua = 'cd $dir && nvim -l $fileName',
                sh = 'cd $dir && bash $fileName',
                bash = 'cd $dir && bash $fileName',
                javascript = 'cd $dir && node $fileName',
                -- Node 22.18+ runs TypeScript directly by stripping the types (no enums).
                typescript = 'cd $dir && node $fileName',
                go = 'cd $dir && go run $fileName',
                rust = {
                    'cd $dir &&',
                    'rustc --edition 2021 $fileName',
                    '-o /tmp/$fileNameWithoutExt &&',
                    '/tmp/$fileNameWithoutExt',
                },
            },
        })

        -- code_runner's :RunClose only knows its term/tab buffers; in float mode
        -- close the runner window and wipe its terminal buffer too (stops the job).
        local function close_runner()
            local closed = false
            for _, win in ipairs(vim.api.nvim_list_wins()) do
                local buf = vim.api.nvim_win_get_buf(win)
                if vim.bo[buf].filetype == 'crunner' then
                    if #vim.api.nvim_list_wins() > 1 then
                        pcall(vim.api.nvim_win_close, win, true)
                    else
                        vim.cmd('enew')
                    end
                    if vim.api.nvim_buf_is_valid(buf) then
                        pcall(vim.api.nvim_buf_delete, buf, { force = true })
                    end
                    closed = true
                end
            end
            if not closed then
                vim.cmd('RunClose')
            end
        end

        vim.keymap.set('n', '<leader>er', '<cmd>RunCode<cr>', { desc = 'Run code (filetype or project)' })
        vim.keymap.set('n', '<leader>ef', '<cmd>RunFile<cr>', { desc = 'Run current file' })
        vim.keymap.set('n', '<leader>ep', '<cmd>RunProject<cr>', { desc = 'Run project' })
        vim.keymap.set('n', '<leader>ec', close_runner, { desc = 'Close code runner' })
    end,
}
