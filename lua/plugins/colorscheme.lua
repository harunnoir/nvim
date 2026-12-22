--[[ return {
    'harunnoir/grvmt',
    lazy = false,
    priority = 1000,
    config = function()
        require('grvmt').setup({
            contrast = 'soft',

            -- your tweaks go here
            on_highlights = function(hl, c)
                hl['@function.macro.bang'] = { fg = c.yellow }
                hl['@string.interpolation'] = { fg = c.aqua }

                -- types
                for _, group in ipairs({
                    'Type', 'Structure', 'Typedef',
                    '@type.builtin', '@lsp.type.builtinType',
                }) do
                    hl[group] = { fg = c.aqua, italic = true }
                end

                -- blue: function definitions only
                hl['@function'] = { fg = c.blue }
                hl['@function.method'] = { fg = c.blue }
                hl['@function.call'] = { fg = c.fg }
                hl['@function.method.call'] = { fg = c.fg }
                hl['@lsp.type.function'] = {}
                hl['@lsp.type.method'] = {}

                -- quieter self / cls
                hl['@variable.builtin'] = { fg = c.fg, italic = true }
                hl['@lsp.type.selfParameter'] = { link = '@variable.builtin' }
            end,
        })
        vim.cmd.colorscheme('grvmt')
    end,
} ]]

--[[ return {
    'harunnoir/grvmt',
    config = function()
        require('grvmt').setup({
            contrast = 'soft',

            -- your tweaks go here
            on_highlights = function(hl, c)
                hl['@function.macro.bang'] = { fg = c.yellow }
                hl['@string.interpolation'] = { fg = c.aqua }
                hl['Type'] = { fg = c.aqua, italic = true }
                hl['Structure'] = { fg = c.aqua, italic = true }
                hl['Typedef'] = { fg = c.aqua, italic = true }
                hl['@type.builtin'] = { fg = c.aqua, italic = true }
            end,
        })
        vim.cmd.colorscheme('grvmt')
    end,
} ]]

return {
    'harunnoir/grvmt',
    lazy = false,
    priority = 1000,
    config = function()
        require('grvmt').setup({
            contrast = 'soft',

            on_highlights = function(hl, c)
                hl['@function.macro.bang'] = { fg = c.yellow }
                hl['@string.interpolation'] = { fg = c.aqua }

                -- types
                for _, group in ipairs({
                    'Type',
                    'Structure',
                    'Typedef',
                    '@type.builtin',
                    '@lsp.type.builtinType',
                }) do
                    hl[group] = { fg = c.aqua, italic = true }
                end

                -- blue: all functions and methods
                for _, group in ipairs({
                    '@function',
                    '@function.call',
                    '@function.method',
                    '@function.method.call',
                    '@function.builtin',
                    '@function.macro',
                    '@method',
                    '@lsp.type.function',
                    '@lsp.type.method',
                }) do
                    hl[group] = { fg = c.blue }
                end

                -- quieter self / cls
                hl['@variable.builtin'] = { fg = c.fg, italic = true }
                hl['@lsp.type.selfParameter'] = {
                    link = '@variable.builtin',
                }
            end,
        })

        vim.cmd.colorscheme('grvmt')
    end,
}
