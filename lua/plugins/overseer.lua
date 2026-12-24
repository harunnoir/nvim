-- Task runner: builds, tests and other jobs from Make, Cargo, npm, VS Code tasks, ...
-- It keeps previous tasks and their output; nothing runs by itself.
return {
    'stevearc/overseer.nvim',
    config = function()
        require('overseer').setup()

        vim.keymap.set('n', '<leader>ot', '<cmd>OverseerToggle<cr>', { desc = 'Toggle task list' })
        vim.keymap.set('n', '<leader>or', '<cmd>OverseerRun<cr>', { desc = 'Run task' })
        vim.keymap.set('n', '<leader>oa', '<cmd>OverseerTaskAction<cr>', { desc = 'Task action' })
        vim.keymap.set('n', '<leader>os', '<cmd>OverseerShell<cr>', { desc = 'Run shell command as task' })
    end,
}
