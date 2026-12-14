-- Example colorscheme: a small light theme. Try it with `:colorscheme paper`.
-- It sets only the groups most files use; everything else falls back to these.
vim.cmd.highlight('clear')
if vim.fn.exists('syntax_on') == 1 then
    vim.cmd.syntax('reset')
end
vim.g.colors_name = 'paper'
vim.o.background = 'light'

local c = {
    bg = '#f6f1e7',
    fg = '#2f2b26',
    dim = '#8c8478',
    line = '#ebe4d6',
    sel = '#d9cfba',
    red = '#b3402f',
    yellow = '#9a6a00',
    orange = '#b5601b',
    green = '#4f7a28',
    blue = '#2f6690',
    purple = '#76508c',
    aqua = '#2e7a6f',
}

local groups = {
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.line },
    CursorLine = { bg = c.line },
    Visual = { bg = c.sel },
    LineNr = { fg = c.dim },
    CursorLineNr = { fg = c.orange, bold = true },
    SignColumn = { bg = c.bg },
    Comment = { fg = c.dim, italic = true },
    Constant = { fg = c.purple },
    String = { fg = c.green },
    Identifier = { fg = c.blue },
    Function = { fg = c.blue, bold = true },
    Statement = { fg = c.red },
    Keyword = { fg = c.red },
    Type = { fg = c.yellow },
    PreProc = { fg = c.aqua },
    Special = { fg = c.orange },
    Title = { fg = c.orange, bold = true },
    Todo = { fg = c.bg, bg = c.yellow },
    Underlined = { fg = c.blue, underline = true },
    Directory = { fg = c.blue },
    Search = { bg = c.sel },
    IncSearch = { fg = c.bg, bg = c.orange },
    MatchParen = { bg = c.sel, bold = true },
    StatusLine = { fg = c.fg, bg = c.sel },
    StatusLineNC = { fg = c.dim, bg = c.line },
    WinSeparator = { fg = c.sel },
    Pmenu = { fg = c.fg, bg = c.line },
    PmenuSel = { bg = c.sel },
    NonText = { fg = c.sel },
    Folded = { fg = c.dim, bg = c.line },
    Error = { fg = c.red },
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.aqua },
    DiffAdd = { bg = '#e0ead2' },
    DiffChange = { bg = '#f0e6c8' },
    DiffDelete = { bg = '#f2d6d0' },
}

for name, value in pairs(groups) do
    vim.api.nvim_set_hl(0, name, value)
end
