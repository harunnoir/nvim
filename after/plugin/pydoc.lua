-- after/plugins/docpy.lua

-- Python documentation using pydoc
local function pydoc(topic, vertical)
    topic = topic or vim.fn.expand('<cword>')

    if topic == '' then
        vim.notify('No Python documentation topic specified', vim.log.levels.WARN)
        return
    end

    local output = vim.fn.system({
        'python3',
        '-m',
        'pydoc',
        topic,
    })

    if vim.v.shell_error ~= 0 or output == '' then
        vim.notify('No documentation found for: ' .. topic, vim.log.levels.WARN)
        return
    end

    local buf = vim.api.nvim_create_buf(false, true)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(output, '\n'))

    vim.bo[buf].filetype = 'man'
    vim.bo[buf].modifiable = false
    vim.bo[buf].bufhidden = 'wipe'

    if vertical then
        vim.cmd('vsplit')
    else
        vim.cmd('split')
    end

    vim.api.nvim_win_set_buf(0, buf)

    vim.keymap.set('n', 'q', '<cmd>close<CR>', { buffer = buf, silent = true })

    vim.keymap.set('n', 'K', function()
        pydoc(vim.fn.expand('<cword>'))
    end, { buffer = buf, silent = true })
end

-- Commands
vim.api.nvim_create_user_command('PyDoc', function(opts)
    pydoc(opts.args, false)
end, {
    nargs = '?',
    complete = 'file',
    desc = 'Open Python documentation',
})

vim.api.nvim_create_user_command('PyDocV', function(opts)
    pydoc(opts.args, true)
end, {
    nargs = '?',
    desc = 'Open Python documentation in vertical split',
})

-- Keymaps
-- <leader>pd is uv.nvim's "remove package"; pydoc lives on <leader>ph.
vim.keymap.set('n', '<leader>ph', function()
    pydoc(vim.fn.expand('<cword>'))
end, { desc = 'Python documentation' })

vim.keymap.set('n', '<leader>pH', function()
    pydoc(vim.fn.expand('<cword>'), true)
end, { desc = 'Python documentation (vertical)' })
