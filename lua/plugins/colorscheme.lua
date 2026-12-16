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

        --[[ require('limei').setup({
            palette = {
                fg = '#a9a59f',
                variable = '#a9a59f',
                callable = '#988a7f',    -- taupe, restored
                structure = '#967a6d',
                literal = '#818b7a',
                numeric = '#a48471',     -- copper
                type = '#849b88',        -- sage grey
                symbol = '#8b8289',
                -- symbol = '#a47083',    -- dimmed pink (was #8b8289 lavender-grey)
                -- symbol = '#9b697b',    -- dimmer pink (was #a47083)
                logic = '#9a7f86',       -- dusty mauve
                conflict = '#9a6f68',
                transform = '#977b64',
                error = '#967679',
                information = '#798183',
                navigation = '#a0937c',  -- greige
                success = '#78846d',
                warning = '#9f886a',
            },
            highlights = {
                LimeiOperator = { fg = '#837f78' },
                MCursor = { fg = '#101010', bg = '#8d818a' },

                WinSeparator = { fg = '#373330' },

                MatchParen = { fg = '#98746b', bold = true },
                LimeiMatchDelimiter = { fg = '#98746b', bold = true },

                LspReferenceText = { bg = '#171717' },
                LspReferenceRead = { bg = '#171717' },
                LspReferenceWrite = { bg = '#171717' },

                -- sticky scope header (nvim-treesitter-context)
                TreesitterContext = { bg = '#1a1917' },
                TreesitterContextLineNumber = { fg = '#64605a', bg = '#1a1917' },
                TreesitterContextBottom = { underline = true, sp = '#373330' },
                TreesitterContextLineNumberBottom = { underline = true, sp = '#373330' },
                TreesitterContextSeparator = { fg = '#373330' },

                -- active line: warm, visible, but still well below the visual selection (#292724)
                CursorLine = { bg = 'NONE' },
                CursorLineSign = { bg = '#1c1a18' },
                CursorLineFold = { bg = '#1c1a18' },

                -- line number of the active line carries the accent
                CursorLineNr = { fg = '#a2736c', bg = '#1c1a18', bold = true },




                Visual = { bg = '#3a2b29' },      -- brick wash, same hue family as the line number
                VisualNOS = { bg = '#3a2b29' },

                -- jump label: colored letter, no background
                FlashLabel = { fg = '#b5806f', bg = 'NONE', bold = true },

                -- other matches: quiet grey text
                FlashMatch = { fg = '#837f78', bg = 'NONE' },

                -- the match you're currently on
                FlashCurrent = { fg = '#a9a59f', bg = 'NONE', bold = true },

                -- everything else dims while jumping
                FlashBackdrop = { fg = '#4a4641' },

                -- the search prompt
                FlashPrompt = { bg = 'NONE' },
                FlashPromptIcon = { fg = '#a2736c', bg = 'NONE' },
                -- the folded line: same warm tone as the active line
                Folded = { fg = '#8a857d', bg = '#1c1a18' },
                UfoFoldedBg = { bg = '#1c1a18' },
                UfoFoldedFg = { fg = '#8a857d' },

                -- the "󰁂 12 lines" count and ellipsis
                UfoFoldedEllipsis = { fg = '#a2736c', bg = '#1c1a18', bold = true },

                -- when your cursor is on the fold: a touch brighter
                UfoCursorFoldedLine = { bg = '#221f1c' },

                FoldColumn = { fg = '#5a5650', bg = 'NONE' },

            },
        }) ]]

        require("limei").setup({
            palette = {
                fg          = "#a29e98",
                variable    = "#a29e98",
                callable    = "#948b84",
                structure   = "#8f7c74",
                literal     = "#838a7e",
                numeric     = "#9d8678", -- copper (was #998a76 amber)
                type        = "#8d928e", -- sage grey (was #94917e olive)
                symbol      = "#898388",
                logic       = "#938580", -- rose-beige (was #878571 olive)
                conflict    = "#8f7973",
                transform   = "#907d6e",
                error       = "#8f797b",
                information = "#7b8082",
                navigation  = "#998c87", -- rose-beige (was #8d8874 olive-gold)
                success     = "#7a8273",
                warning     = "#998a76",
            },
            highlights = {
                LimeiOperator = { fg = '#837f78' },
                MCursor = { fg = '#101010', bg = '#8d818a' },

                WinSeparator = { fg = '#373330' },

                MatchParen = { fg = '#98746b', bold = true },
                LimeiMatchDelimiter = { fg = '#98746b', bold = true },

                LspReferenceText = { bg = '#171717' },
                LspReferenceRead = { bg = '#171717' },
                LspReferenceWrite = { bg = '#171717' },

                -- sticky scope header (nvim-treesitter-context)
                TreesitterContext = { bg = '#1a1917' },
                TreesitterContextLineNumber = { fg = '#64605a', bg = '#1a1917' },
                TreesitterContextBottom = { underline = true, sp = '#373330' },
                TreesitterContextLineNumberBottom = { underline = true, sp = '#373330' },
                TreesitterContextSeparator = { fg = '#373330' },

                -- active line: warm, visible, but still well below the visual selection (#292724)
                CursorLine = { bg = 'NONE' },
                CursorLineSign = { bg = '#1c1a18' },
                CursorLineFold = { bg = '#1c1a18' },

                -- line number of the active line carries the accent
                CursorLineNr = { fg = '#a2736c', bg = '#1c1a18', bold = true },




                Visual = { bg = '#3a2b29' },      -- brick wash, same hue family as the line number
                VisualNOS = { bg = '#3a2b29' },

                -- jump label: colored letter, no background
                FlashLabel = { fg = '#b5806f', bg = 'NONE', bold = true },

                -- other matches: quiet grey text
                FlashMatch = { fg = '#837f78', bg = 'NONE' },

                -- the match you're currently on
                FlashCurrent = { fg = '#a9a59f', bg = 'NONE', bold = true },

                -- everything else dims while jumping
                FlashBackdrop = { fg = '#4a4641' },

                -- the search prompt
                FlashPrompt = { bg = 'NONE' },
                FlashPromptIcon = { fg = '#a2736c', bg = 'NONE' },
                -- the folded line: same warm tone as the active line
                Folded = { fg = '#8a857d', bg = '#1c1a18' },
                UfoFoldedBg = { bg = '#1c1a18' },
                UfoFoldedFg = { fg = '#8a857d' },

                -- the "󰁂 12 lines" count and ellipsis
                UfoFoldedEllipsis = { fg = '#a2736c', bg = '#1c1a18', bold = true },

                -- when your cursor is on the fold: a touch brighter
                UfoCursorFoldedLine = { bg = '#221f1c' },

                FoldColumn = { fg = '#5a5650', bg = 'NONE' },

            },
        })

        vim.cmd.colorscheme('gruvbox-material')
    end,
}
