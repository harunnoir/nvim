-- Zen mode: <leader>z hides the editor chrome (numbers, signs, statusline) and brings it back.

local zen_enabled = false
local saved_options = {}

local function zen_mode()
    zen_enabled = not zen_enabled

    if zen_enabled then
        -- Save current options
        saved_options = {
            number = vim.opt.number:get(),
            relativenumber = vim.opt.relativenumber:get(),
            signcolumn = vim.opt.signcolumn:get(),
            foldcolumn = vim.opt.foldcolumn:get(),
            cursorline = vim.opt.cursorline:get(),
            showmode = vim.opt.showmode:get(),
            laststatus = vim.opt.laststatus:get(),
            ruler = vim.opt.ruler:get(),
            showcmd = vim.opt.showcmd:get(),
            list = vim.opt.list:get(),
            listchars = vim.opt.listchars:get(),
            colorcolumn = vim.opt.colorcolumn:get(),
        }

        -- Hide editor distractions
        vim.opt.number = false
        vim.opt.relativenumber = false
        vim.opt.signcolumn = 'no'
        vim.opt.foldcolumn = '0'
        vim.opt.cursorline = false
        vim.opt.showmode = false
        vim.opt.laststatus = 0
        vim.opt.ruler = false
        vim.opt.showcmd = false

        -- Hide invisible characters
        vim.opt.list = false
        vim.opt.listchars = {}

        -- Hide color columns
        vim.opt.colorcolumn = ''

        vim.notify('Zen mode enabled 🧘', vim.log.levels.INFO)
    else
        -- Restore original options
        for option, value in pairs(saved_options) do
            vim.opt[option] = value
        end

        vim.notify('Zen mode disabled', vim.log.levels.INFO)
    end
end

-- Toggle with <leader>z
vim.keymap.set('n', '<leader>z', zen_mode, {
    desc = 'Toggle Zen Mode',
})
