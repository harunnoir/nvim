-- A flat statusline on the buffer's own background. Every part answers a
-- question you have while coding, and hides when the answer is "nothing":
--
--   file name  [unsaved dot]  [eye: not editable]  [git: branch +n ~n -n]
--                                  [recording]  [errors/warnings]  [LSP]
--
-- Lives in after/plugin/, so it overrides earlier statusline settings.
-- Needs a Nerd Font for the icons.

local icons = {
    readonly = '\u{f06e}', -- eye
    modified = '\u{f111}', -- dot
    lsp = '\u{f085}', -- gears
    branch = '\u{e0a0}',
    error = '\u{f057}',
    warn = '\u{f071}',
    record = '\u{f111}',
}

-- Text coming from files and plugins must not be read as statusline codes.
local function escape(text)
    return (text:gsub('%%', '%%%%'))
end

-- Which file am I in, and is it safe? Unsaved dot, eye when not editable.
local function file()
    local name = vim.fn.expand('%:t')
    if name == '' then
        name = vim.bo.filetype ~= '' and vim.bo.filetype or '[No Name]'
    end
    local icon = require('mini.icons').get('file', name)
    local text = ' ' .. icon .. '  ' .. escape(name)
    if vim.bo.modified then
        text = text .. ' %#StatusModified#' .. icons.modified .. '%#StatusLine#'
    end
    if vim.bo.readonly or not vim.bo.modifiable then
        text = text .. ' ' .. icons.readonly
    end
    return text
end

-- What did I change? Empty unless gitsigns reports changed lines.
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
    local head = status.head or ''
    if head ~= '' then
        head = icons.branch .. ' ' .. escape(head) .. ' '
    end
    return '   %#StatusLine#' .. head .. table.concat(parts, ' ') .. '%#StatusLine#'
end

-- Am I in the middle of recording a macro? Easy to forget, hard to notice.
local function recording()
    local reg = vim.fn.reg_recording()
    if reg == '' then
        return ''
    end
    return '%#StatusRecord#' .. icons.record .. ' @' .. reg .. '%#StatusLine#   '
end

-- What is wrong in this file? Counts of errors and warnings, nothing if clean.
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

-- Is a language server running for this file, and which one?
local function lsp()
    local names = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        names[#names + 1] = client.name
    end
    if #names == 0 then
        return ''
    end
    return icons.lsp .. ' : ' .. escape(table.concat(names, ', ')) .. ' '
end

local function statusline()
    -- %< truncates here when narrow; %= pushes the right-hand parts over.
    return '%#StatusLine#' .. file() .. git() .. '%<%=' .. recording() .. problems() .. lsp()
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
-- These changes do not redraw the statusline by themselves.
vim.api.nvim_create_autocmd('User', {
    group = group,
    pattern = 'GitSignsUpdate',
    callback = function()
        vim.cmd.redrawstatus()
    end,
})
vim.api.nvim_create_autocmd({ 'DiagnosticChanged', 'RecordingEnter', 'RecordingLeave' }, {
    group = group,
    callback = function()
        vim.cmd.redrawstatus()
    end,
})
