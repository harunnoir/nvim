-- Colorscheme: grvmt, a small gruvbox-material-derived theme.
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
}
