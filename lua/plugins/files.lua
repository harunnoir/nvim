-- File explorer: edit a directory like a buffer, save to apply the changes.
--   -          open the parent directory (Oil, the default for `nvim .` too)
--   <leader>fe file tree sidebar (Snacks, set up in picker.lua)
-- Inside Oil:  g? help   g. toggle hidden
--              q close   <C-v> / <C-x> open in a vertical / horizontal split
-- Git status and diagnostics marks come from the two small extensions below,
-- left on their defaults.
return {
    { src = 'stevearc/oil.nvim' },
    { src = 'refractalize/oil-git-status.nvim' },
    { src = 'JezerM/oil-lsp-diagnostics.nvim' },

    config = function()
        require('oil').setup({
            default_file_explorer = true,
            -- Recoverable deletes, but only when trash-put exists.
            delete_to_trash = vim.fn.executable('trash-put') == 1,
            columns = { 'icon', 'permissions', 'size', 'mtime' },
            -- Edits that are obviously safe (create, move, copy) skip the prompt;
            -- deletes still ask.
            skip_confirm_for_simple_edits = true,
            -- Changes made outside Neovim show up without a manual refresh.
            watch_for_changes = true,
            -- Keep the cursor on file names, not on the icon column.
            constrain_cursor = 'name',
            win_options = {
                signcolumn = 'yes:2', -- oil-git-status draws its marks here
            },
            view_options = {
                show_hidden = false,
                natural_order = true,
                is_always_hidden = function(name)
                    return name == '..' or name == '.git'
                end,
            },
            float = { max_width = 100, max_height = 35 },
            keymaps = {
                -- <C-h>/<C-l> belong to tmux navigation (plugins/tmux.lua).
                ['<C-h>'] = false,
                ['<C-l>'] = false,
                ['<C-v>'] = { 'actions.select', opts = { vertical = true }, desc = 'Open in a vertical split' },
                ['<C-x>'] = { 'actions.select', opts = { horizontal = true }, desc = 'Open in a horizontal split' },
                ['q'] = { 'actions.close', desc = 'Close Oil' },
            },
        })

        require('oil-git-status').setup()
        require('oil-lsp-diagnostics').setup()

        vim.keymap.set('n', '-', '<cmd>Oil<cr>', { desc = 'Open the parent directory' })

        -- Tree view comes from snacks.nvim (set up in picker.lua).
        vim.keymap.set('n', '<leader>fe', function()
            Snacks.explorer({ layout = { preset = 'sidebar', preview = false } })
        end, { desc = 'File tree' })
    end,
}
