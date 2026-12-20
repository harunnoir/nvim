-- Editor options. Grouped by purpose, not alphabetically.
local opt = vim.opt

-- Tools installed by sh/ live in two folders (sh/home.sh shows them): one for Neovim's
-- helpers, one for language tools. The installers remember them in a file; read it here so
-- Neovim finds the tools even when the shell never exported PATH. No file means the
-- default, ~/.local.
local home = vim.uv.os_homedir() or vim.env.HOME
local gopath = vim.env.GOPATH
if (not gopath or gopath == '') and vim.fn.executable('go') == 1 then
    gopath = vim.fn.systemlist({ 'go', 'env', 'GOPATH' })[1]
end
local go_bin = ((gopath and gopath ~= '') and gopath or (home .. '/go')) .. '/bin'
local dirs = { go_bin, (vim.env.CARGO_HOME or (home .. '/.cargo')) .. '/bin', home .. '/.local/bin' }

local core, lang = vim.env.NVIM_TOOLS_HOME, vim.env.NVIM_LANG_HOME
if not core or not lang then
    local file = io.open(vim.fn.stdpath('state') .. '/tools-home')
    if file then
        local saved_core = vim.trim(file:read('*l') or '')
        local saved_lang = vim.trim(file:read('*l') or '')
        file:close()
        core = core or saved_core
        lang = lang or saved_lang
    end
end
core = (core and core ~= '') and core or nil
lang = (lang and lang ~= '') and lang or core

-- Other files use this to find libraries the installers put there (see lua/plugins/fugit2.lua).
vim.g.tools_core = core or (home .. '/.local')

-- Last in the list is first on PATH, so the chosen folders win over the defaults.
if core and core ~= home .. '/.local' then
    table.insert(dirs, core .. '/bin')
end
if lang and lang ~= home .. '/.local' then
    vim.env.CARGO_HOME = lang .. '/cargo'
    vim.env.RUSTUP_HOME = lang .. '/rustup'
    vim.env.GOPATH = lang .. '/go'
    vim.list_extend(dirs, { lang .. '/cargo/bin', lang .. '/go/bin', lang .. '/bin' })
end

-- Add each directory to PATH only if it exists and is not already there.
for _, dir in ipairs(dirs) do
    local present = (':' .. vim.env.PATH .. ':'):find(':' .. dir .. ':', 1, true)
    if vim.fn.isdirectory(dir) == 1 and not present then
        vim.env.PATH = dir .. ':' .. vim.env.PATH
    end
end

-- Files: undo history survives, no swap or backup litter.
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.autowrite = true
opt.confirm = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.ttimeoutlen = 10

-- Search.
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
if vim.fn.executable('rg') == 1 then
    opt.grepprg = 'rg --vimgrep --smart-case --hidden'
    opt.grepformat = '%f:%l:%c:%m'
end

-- Indentation. Per-filetype overrides live in after/ftplugin/.
opt.expandtab = true
opt.smartindent = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4

-- Interface.
opt.laststatus = 3
opt.showmode = false
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = 'yes'
opt.scrolloff = 4
opt.sidescrolloff = 4
opt.wrap = false
opt.linebreak = true
opt.smoothscroll = true
opt.winborder = 'rounded'
opt.pumheight = 12
opt.mouse = 'a'
opt.clipboard = 'unnamedplus'
opt.shortmess:append('Ic')

-- Splits open where the eye already is.
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = 'screen'

-- Show invisible characters.
opt.list = true
opt.listchars = { space = '·', eol = '↵', tab = '→ ', nbsp = '␣', extends = '›' } -- ↲ ⤶ ↵ ↴ → » ⇢ ⇥
--[[ opt.listchars = {
  space    = '·',
  tab      = '→ ',
  eol      = '↵',
  nbsp     = '⎵',
  extends  = '›',
  precedes = '‹',
  trail    = '·',
  conceal  = '┊',
  multispace = '·',
} ]]
opt.fillchars = {
    eob = '~',
    fold = ' ',
    foldopen = '⌄',
    foldclose = '›',
    foldsep = ' ',
}

-- Folds are managed by nvim-ufo, using Tree-sitter and indentation.
opt.foldcolumn = '1'
opt.foldmethod = 'manual'
opt.foldexpr = ''
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true

-- Neovide only; these globals do nothing in a terminal.
if vim.g.neovide then
    vim.g.neovide_remember_window_size = true
    vim.g.neovide_hide_mouse_when_typing = true
    vim.g.neovide_cursor_animation_length = 0.06
end
