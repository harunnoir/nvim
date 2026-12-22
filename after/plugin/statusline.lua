-- Less is more. The statusline only shows what you could lose work over or
-- must react to; everything else you look up when you want it (:Tools).
--
--   file name  [unsaved dot]  [eye: not editable]  [git, only if changed]
--                  [lsp servers]  [macro recording]  [errors/warnings]
--
-- Lives in after/plugin/. Needs a Nerd Font for the icons.

local icons = {
    readonly = '\u{f06e}', -- eye
    modified = '\u{f111}', -- dot
    branch = '\u{e725}', -- nf-dev-git_branch
    error = '\u{f057}',
    warn = '\u{f071}',
    record = '\u{f111}',
}

-- Text from files and plugins must not be read as statusline codes.
local function escape(text)
    return (text:gsub('%%', '%%%%'))
end

local function file()
    local name = vim.fn.expand('%:t')
    if name == '' then
        name = vim.bo.filetype ~= '' and vim.bo.filetype or '[No Name]'
    end
    local text = ' ' .. require('mini.icons').get('file', name) .. '  ' .. escape(name)
    if vim.bo.modified then
        text = text .. ' %#StatusModified#' .. icons.modified .. '%#StatusLine#'
    end
    if vim.bo.readonly or not vim.bo.modifiable then
        text = text .. ' ' .. icons.readonly
    end
    return text
end

-- Empty unless gitsigns reports changed lines.
local function git()
    local status = vim.b.gitsigns_status_dict
    if not status then
        return ''
    end
    local parts = {}
    local function count(value, sign, group)
        if value and value > 0 then
            parts[#parts + 1] = '%#' .. group .. '#' .. sign .. value
        end
    end
    count(status.added, '+', 'StatusGitAdd')
    count(status.changed, '~', 'StatusGitChange')
    count(status.removed, '-', 'StatusGitDelete')
    if #parts == 0 then
        return ''
    end
    local head = (status.head or '') ~= '' and (icons.branch .. ' ' .. escape(status.head) .. ' ') or ''
    return '   %#StatusLine#' .. head .. table.concat(parts, ' ') .. '%#StatusLine#'
end

-- Empty unless a language server is attached to this buffer.
local function lsp()
    local names = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        names[#names + 1] = client.name
    end
    if #names == 0 then
        return ''
    end
    return '%#StatusLsp#lsp: ' .. escape(table.concat(names, ', ')) .. '%#StatusLine#   '
end

local function recording()
    local reg = vim.fn.reg_recording()
    if reg == '' then
        return ''
    end
    return '%#StatusRecord#' .. icons.record .. ' @' .. reg .. '%#StatusLine#   '
end

local function problems()
    local counts = vim.diagnostic.count(0)
    local errors = counts[vim.diagnostic.severity.ERROR] or 0
    local warns = counts[vim.diagnostic.severity.WARN] or 0
    local text = ''
    if errors > 0 then
        text = text .. '%#StatusError#' .. icons.error .. ' ' .. errors .. '  '
    end
    if warns > 0 then
        text = text .. '%#StatusWarn#' .. icons.warn .. ' ' .. warns .. '  '
    end
    return text .. '%#StatusLine#'
end

local function statusline()
    -- %< truncates here when narrow; %= pushes the right-hand parts over.
    return '%#StatusLine#' .. file() .. git() .. '%<%=' .. lsp() .. recording() .. problems()
end

local function set_colors()
    local function get(name)
        return vim.api.nvim_get_hl(0, { name = name, link = false })
    end
    local normal = get('Normal')
    local function color(group, source)
        vim.api.nvim_set_hl(0, group, { fg = get(source).fg, bg = normal.bg })
    end
    vim.api.nvim_set_hl(0, 'StatusLine', { fg = normal.fg, bg = normal.bg })
    vim.api.nvim_set_hl(0, 'StatusLineNC', { fg = get('Comment').fg, bg = normal.bg })
    color('StatusGitAdd', 'Added')
    color('StatusGitChange', 'Changed')
    color('StatusGitDelete', 'Removed')
    color('StatusError', 'DiagnosticError')
    color('StatusWarn', 'DiagnosticWarn')
    color('StatusLsp', 'DiagnosticInfo')
    color('StatusModified', 'DiagnosticWarn')
    color('StatusRecord', 'DiagnosticError')
end

require('mini.statusline').setup({
    content = { active = statusline, inactive = statusline },
})
vim.opt.laststatus = 3

local group = vim.api.nvim_create_augroup('config_statusline', { clear = true })
set_colors()
vim.api.nvim_create_autocmd('ColorScheme', { group = group, callback = set_colors })
-- Wrapped on purpose: autocmd callbacks receive an event table, and passing
-- vim.cmd.redrawstatus directly would treat it as command options.
local function redraw()
    vim.cmd.redrawstatus()
end

vim.api.nvim_create_autocmd('User', {
    group = group,
    pattern = 'GitSignsUpdate',
    callback = redraw,
})
vim.api.nvim_create_autocmd({ 'DiagnosticChanged', 'RecordingEnter', 'RecordingLeave', 'LspAttach', 'LspDetach' }, {
    group = group,
    callback = redraw,
})

-- :Tools -- the details the statusline leaves out, when you ask for them.
vim.api.nvim_create_user_command('Tools', function()
    local buf = vim.api.nvim_get_current_buf()
    local lines = { 'filetype: ' .. (vim.bo[buf].filetype ~= '' and vim.bo[buf].filetype or '-') }

    local servers = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
        servers[#servers + 1] = client.name
    end
    lines[#lines + 1] = 'lsp: ' .. (#servers > 0 and table.concat(servers, ', ') or 'none')

    local ok, conform = pcall(require, 'conform')
    if ok then
        local names = {}
        for _, f in ipairs(conform.list_formatters(buf)) do
            names[#names + 1] = f.name .. (f.available and '' or ' (not installed)')
        end
        lines[#lines + 1] = 'formatters: ' .. (#names > 0 and table.concat(names, ', ') or 'none (lsp fallback)')
    end

    local lint = package.loaded['lint']
    local linters = lint and lint.linters_by_ft and lint.linters_by_ft[vim.bo[buf].filetype] or {}
    lines[#lines + 1] = 'linters: ' .. (#linters > 0 and table.concat(linters, ', ') or 'none (lsp diagnostics only)')
    lines[#lines + 1] = 'treesitter: ' .. (vim.treesitter.highlighter.active[buf] and 'on' or 'off')

    vim.notify(table.concat(lines, '\n'), vim.log.levels.INFO, { title = 'Tools' })
end, { desc = 'Show LSP, formatters, linters and treesitter for this buffer' })
