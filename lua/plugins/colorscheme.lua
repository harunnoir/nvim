-- Colorscheme: gruvbox-material is the one in use; everforest, lackluster,
-- farout, miasma and limei are kept so you can switch with :colorscheme <name>.
-- More schemes are in extra/colorschemes.lua.
return {
    'sainnhe/gruvbox-material',
    'sainnhe/everforest',
    'slugbyte/lackluster.nvim',
    'farout.nvim/farout.nvim',
    'xero/miasma.nvim',
    { src = 'harunnoir/limei.nvim', version = 'stable/v1.3' },
    config = function()
        vim.g.everforest_background = 'medium'

        -- gruvbox-material is configured through vim.g, as its README shows.
        vim.g.gruvbox_material_background = 'soft'
        vim.g.gruvbox_material_foreground = 'material'
        vim.g.gruvbox_material_enable_italic = 1
        vim.g.gruvbox_material_ui_contrast = 'low'
        vim.g.gruvbox_material_float_style = 'dim'
        vim.g.gruvbox_material_show_eob = 1
        vim.g.gruvbox_material_diagnostic_text_highlight = 1
        vim.g.gruvbox_material_diagnostic_virtual_text = 'colored'
        vim.g.gruvbox_material_better_performance = 1

        vim.cmd.colorscheme('gruvbox-material')
    end,
}
