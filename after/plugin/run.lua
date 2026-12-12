-- Run code: <leader>rr runs the visual selection, or the whole buffer when
-- nothing is selected. The language comes from the filetype.
local runners = {
    python = { ext = 'py', cmd = 'python3 {f}' },
    lua = { ext = 'lua', cmd = 'nvim -l {f}' },
    sh = { ext = 'sh', cmd = 'bash {f}' },
    bash = { ext = 'sh', cmd = 'bash {f}' },
    javascript = { ext = 'js', cmd = 'node {f}' },
    go = { ext = 'go', cmd = 'go run {f}' },
    rust = { ext = 'rs', cmd = 'rustc --edition 2021 {f} -o {f}.out && {f}.out' },
    -- Node 22.18+ runs TypeScript directly by stripping the types (no enums).
    typescript = { ext = 'ts', cmd = 'node {f}' },
    c = { ext = 'c', cmd = 'cc -Wall -Wextra -Werror {f} -o {f}.out && {f}.out' },
    cpp = { ext = 'cpp', cmd = 'c++ -Wall -Wextra -Werror {f} -o {f}.out && {f}.out' },
}

local function run_code()
    local runner = runners[vim.bo.filetype]
    if not runner then
        return vim.notify('No runner for filetype "' .. vim.bo.filetype .. '"', vim.log.levels.WARN)
    end

    local mode = vim.fn.mode()
    local lines
    if mode == 'v' or mode == 'V' or mode == '\22' then
        lines = vim.fn.getregion(vim.fn.getpos('v'), vim.fn.getpos('.'), { type = mode })
        -- A selected block that is indented would be a syntax error on its own.
        lines = vim.split(vim.text.indent(0, table.concat(lines, '\n')), '\n')
        vim.api.nvim_feedkeys(vim.keycode('<Esc>'), 'nx', false)
    else
        lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    end

    local file = vim.fn.tempname() .. '.' .. runner.ext
    vim.fn.writefile(lines, file)
    local cmd = runner.cmd:gsub('{f}', function()
        return vim.fn.shellescape(file)
    end)

    vim.cmd('botright 12new')
    vim.fn.jobstart(cmd, { term = true })
    vim.cmd.startinsert()
end

vim.keymap.set(
    { 'n', 'x' },
    '<leader>r',
    run_code,
    { desc = 'Run selection or buffer' }
)
