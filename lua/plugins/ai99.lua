-- 99: agentic AI workflow (uses the `opencode` CLI as its provider).
-- Needs `opencode` installed and logged in, otherwise the plugin is skipped.
if vim.fn.executable('opencode') == 0 then
    return {}
end

return {
    { src = 'ThePrimeagen/99' },
    -- required by 99 when completion.source = 'blink'
    { src = 'saghen/blink.compat', version = vim.version.range('2.*') },

    config = function()
        local _99 = require('99')
        local basename = vim.fs.basename(vim.uv.cwd())

        _99.setup({
            -- pick one from: opencode models github-copilot
            model = 'github-copilot/claude-sonnet-4.5',
            logger = {
                level = _99.DEBUG,
                path = '/tmp/' .. basename .. '.99.debug',
                print_on_error = true,
            },
            tmp_dir = './tmp', -- must stay inside the cwd
            completion = { source = 'blink' },
            md_files = { 'AGENT.md' },
        })

        local map = vim.keymap.set
        map('n', '<leader>9s', function() _99.search() end, { desc = '99: search' })
        map('v', '<leader>9v', function() _99.visual() end, { desc = '99: visual replace' })
        map('n', '<leader>9x', function() _99.stop_all_requests() end, { desc = '99: stop requests' })
        map('n', '<leader>9l', function() _99.view_logs() end, { desc = '99: logs' })
    end,
}
