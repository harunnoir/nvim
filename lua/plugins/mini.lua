-- mini.nvim: one plugin, several small tools. Only these modules are used.
-- (mini.statusline is set up in after/plugin/statusline.lua.)
return {
    'nvim-mini/mini.nvim',
    config = function()
        -- Text objects: va) vi" vaf and so on, across up to 300 lines.
        require('mini.ai').setup({ n_lines = 300 })

        require('mini.pairs').setup()

        -- Surround, with vim-surround's keys because flash.lua owns `s`:
        --   ysiw"   wrap the word        yss)   wrap the line      ds"   delete the quotes
        --   cs"'    change " to '         viw gs"   wrap a selection (Visual mode)
        require('mini.surround').setup({
            mappings = {
                add = 'ys',
                delete = 'ds',
                replace = 'cs',
                find = 'gsf',
                find_left = 'gsF',
                highlight = 'gsh',
                suffix_last = 'l',
                suffix_next = 'n',
            },
            search_method = 'cover_or_next',
        })
        vim.keymap.set('n', 'yss', 'ys_', { remap = true, desc = 'Surround the line' })

        -- `add` is mapped in Visual mode too, and there `y` is the yank key: with `ys` mapped,
        -- Neovim waited out 'timeoutlen' after every visual `y` to see whether an `s` followed.
        -- That was the lag. Remove it and use `gs` for Visual mode instead (flash owns `S`).
        pcall(vim.keymap.del, 'x', 'ys')
        vim.keymap.set('x', 'gs', [[:<C-u>lua MiniSurround.add('visual')<CR>]], {
            silent = true,
            desc = 'Surround selection',
        })

        -- File and LSP-kind glyphs for oil, snacks and completion.
        local icons = require('mini.icons')
        icons.setup()
        icons.mock_nvim_web_devicons()
        icons.tweak_lsp_kind()

        -- Pause after <leader> (or g, z, [, ]) and see the keys that follow.
        local clue = require('mini.clue')
        clue.setup({
            triggers = {
                { mode = 'n', keys = '<Leader>' },
                { mode = 'x', keys = '<Leader>' },
                { mode = 'n', keys = 'g' },
                { mode = 'n', keys = 'z' },
                { mode = 'n', keys = '[' },
                { mode = 'n', keys = ']' },
            },
            clues = {
                -- Names for the <leader> groups. Add one when you add a group.
                { mode = 'n', keys = '<Leader>4', desc = '+42 school' },
                { mode = 'n', keys = '<Leader>9', desc = '+99 (AI)' },
                { mode = 'n', keys = '<Leader>a', desc = '+whole buffer' },
                { mode = 'n', keys = '<Leader>b', desc = '+buffers' },
                { mode = 'n', keys = '<Leader>c', desc = '+code' },
                { mode = 'n', keys = '<Leader>f', desc = '+find/files' },
                { mode = 'n', keys = '<Leader>g', desc = '+git' },
                { mode = 'n', keys = '<Leader>p', desc = '+python (uv)' },
                { mode = 'n', keys = '<Leader>q', desc = '+problems' },
                { mode = 'n', keys = '<Leader>t', desc = '+toggles' },
                { mode = 'n', keys = '<Leader>u', desc = '+undo' },
                { mode = 'n', keys = '<Leader>w', desc = '+windows' },
                { mode = 'n', keys = '<Leader>x', desc = '+terminal' },
                clue.gen_clues.g(),
                clue.gen_clues.z(),
                clue.gen_clues.marks(),
                clue.gen_clues.registers(),
                clue.gen_clues.windows(),
            },
            window = { delay = 250 },
        })
    end,
}
