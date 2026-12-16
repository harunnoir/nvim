-- Colorscheme: gruvbox-material is the one in use; everforest and limei are
-- kept to switch to (:colorscheme everforest). More are in extra/colorschemes.lua.
-- limei follows its stable/v1.3 branch, so it only changes when you change this line.
return {
    'sainnhe/gruvbox-material',
    'sainnhe/everforest',
    'slugbyte/lackluster.nvim',
    'farout.nvim/farout.nvim',
    'xero/miasma.nvim',
    { src = 'harunnoir/limei.nvim', version = 'stable/v1.3' },
    config = function()
        vim.g.everforest_background = 'medium'

        vim.g.gruvbox_material_background = 'soft'
        vim.g.gruvbox_material_foreground = 'material'
        vim.g.gruvbox_material_enable_italic = 1
        vim.g.gruvbox_material_ui_contrast = 'low'
        vim.g.gruvbox_material_float_style = 'dim'
        vim.g.gruvbox_material_show_eob = 1
        vim.g.gruvbox_material_diagnostic_text_highlight = 1
        vim.g.gruvbox_material_diagnostic_virtual_text = 'colored'
        vim.g.gruvbox_material_better_performance = 1

        -- require("limei").setup({
        --     --[[ palette = {
        --         type       = "#8a938c", -- sage grey instead of olive (int, char, t_result)
        --         logic      = "#9b8279", -- booleans/enums, no longer olive
        --         navigation = "#a08a80", -- #include and paths, now rose-beige
        --         numeric    = "#ab8168", -- numbers, copper instead of amber
        --     }, ]]
        --     palette = {
        --         fg          = "#a29e98", -- was #ada9a3
        --         variable    = "#a29e98",
        --         callable    = "#948b84",
        --         structure   = "#8f7c74",
        --         literal     = "#838a7e",
        --         numeric     = "#998a76",
        --         type        = "#94917e",
        --         symbol      = "#898388",
        --         logic       = "#878571",
        --         conflict    = "#8f7973",
        --         transform   = "#907d6e",
        --         error       = "#8f797b",
        --         information = "#7b8082",
        --         navigation  = "#8d8874",
        --         success     = "#7a8273",
        --         warning     = "#998a76",
        --     },
        --     highlights = {
        --         LimeiOperator = { fg = "#837f78" }, -- ->, -, ==, < are plain grey
        --         MCursor = { fg = "#101010", bg = "#8d818a" },
        --     },
        -- })

        --[[ require('limei').setup({
            palette = {
                fg = '#a29e98',
                variable = '#a29e98',
                callable = '#948b84',
                structure = '#8f7c74',
                literal = '#838a7e',
                numeric = '#9d8678', -- copper (was #998a76 amber)
                type = '#8d928e', -- sage grey (was #94917e olive)
                symbol = '#898388',
                logic = '#938580', -- rose-beige (was #878571 olive)
                conflict = '#8f7973',
                transform = '#907d6e',
                error = '#8f797b',
                information = '#7b8082',
                navigation = '#998c87', -- rose-beige (was #8d8874 olive-gold)
                success = '#7a8273',
                warning = '#998a76',
            },
            highlights = {
                LimeiOperator = { fg = '#837f78' }, -- ->, -, ==, < are plain grey
                MCursor = { fg = '#101010', bg = '#8d818a' },

                WinSeparator = { fg = '#373330' },

                -- active matching bracket/quote: dead brick red
                MatchParen = { fg = '#937770', bold = true },
                LimeiMatchDelimiter = { fg = '#937770', bold = true },

                -- matching symbols: background only, no underline
                LspReferenceText = { bg = '#171717' },
                LspReferenceRead = { bg = '#171717' },
                LspReferenceWrite = { bg = '#171717' },
            },
        }) ]]

require('limei').setup({
    palette = {
        fg = '#a9a59f',
        variable = '#a9a59f',
        callable = '#988a7f',
        structure = '#967a6d',
        literal = '#818b7a',
        numeric = '#a1876b',
        type = '#93917b',       -- sage grey drifting back toward olive
        symbol = '#8b8289',
        logic = '#8d866d',      -- olive returns
        error = '#967679',
        information = '#798183',
        navigation = '#948a71', -- olive-gold returns
        success = '#78846d',
        warning = '#9f886a',
        conflict = '#96766d',
        transform = '#977b64',
    },
    highlights = {
        LimeiOperator = { fg = '#837f78' },
        MCursor = { fg = '#101010', bg = '#8d818a' },
        WinSeparator = { fg = '#373330' },
        MatchParen = { fg = '#9b7469', bold = true },
        LimeiMatchDelimiter = { fg = '#9b7469', bold = true },
        LspReferenceText = { bg = '#171717' },
        LspReferenceRead = { bg = '#171717' },
        LspReferenceWrite = { bg = '#171717' },
    },
})

        vim.cmd.colorscheme('gruvbox-material')
    end,
}
