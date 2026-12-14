-- Example filetype settings: prose-friendly options, and <CR> toggles a checkbox.
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.spell = true
vim.opt_local.shiftwidth = 2
vim.opt_local.expandtab = true

local function toggle_checkbox()
    local line = vim.api.nvim_get_current_line()
    local toggled = line:gsub('%[ %]', '[x]', 1)
    if toggled == line then
        toggled = line:gsub('%[x%]', '[ ]', 1)
    end
    vim.api.nvim_set_current_line(toggled)
end

vim.keymap.set('n', '<CR>', toggle_checkbox, { buffer = true, desc = 'Toggle checkbox' })
