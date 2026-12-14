-- Colorscheme: gruvbox-material is the one in use; everforest and limei are
-- kept to switch to (:colorscheme everforest). More are in extra/colorschemes.lua.
-- limei follows its stable/v1.3 branch, so it only changes when you change this line.
return {
    'sainnhe/gruvbox-material',
    'sainnhe/everforest',
    { src = 'harunnoir/limei.nvim', version = 'stable/v1.3' },
    config = function()
        vim.g.everforest_background = 'medium'

        vim.g.gruvbox_material_background = 'medium'
        vim.g.gruvbox_material_foreground = 'material'
        vim.g.gruvbox_material_enable_italic = 1
        vim.g.gruvbox_material_ui_contrast = 'low'
        vim.g.gruvbox_material_float_style = 'dim'
        vim.g.gruvbox_material_show_eob = 1
        vim.g.gruvbox_material_diagnostic_text_highlight = 1
        vim.g.gruvbox_material_diagnostic_virtual_text = 'colored'
        vim.g.gruvbox_material_better_performance = 1
        vim.cmd.colorscheme('limei')
    end,
}
