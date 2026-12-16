-- ==========================================
-- NEOVIDE CONFIGURATION
-- ==========================================

if not vim.g.neovide then
    return
end

-- ==========================================
-- FONT
-- ==========================================

vim.o.guifont = 'IoskeleyMono Nerd Font Mono:h14'
vim.opt.linespace = 2

-- ==========================================
-- WINDOW
-- ==========================================

vim.g.neovide_remember_window_size = true
vim.g.neovide_fullscreen = false

vim.g.neovide_opacity = 1.0
vim.g.neovide_normal_opacity = 1.0

-- ==========================================
-- FLOATING WINDOWS
-- ==========================================

vim.g.neovide_floating_shadow = true
vim.g.neovide_floating_z_height = 10
vim.g.neovide_light_angle_degrees = 45
vim.g.neovide_light_radius = 5
vim.g.neovide_floating_corner_radius = 0.3

vim.g.neovide_floating_blur_amount_x = 2.0
vim.g.neovide_floating_blur_amount_y = 2.0

-- ==========================================
-- CURSOR ANIMATION
-- ==========================================

vim.g.neovide_cursor_animation_length = 0.08
vim.g.neovide_cursor_short_animation_length = 0.03
vim.g.neovide_cursor_trail_size = 0.7
vim.g.neovide_cursor_antialiasing = true

vim.g.neovide_cursor_animate_in_insert_mode = true
vim.g.neovide_cursor_animate_command_line = true
vim.g.neovide_cursor_smooth_blink = false

-- ==========================================
-- SCROLL ANIMATION
-- ==========================================

vim.g.neovide_scroll_animation_length = 0.15
vim.g.neovide_scroll_animation_far_lines = 3
vim.g.neovide_position_animation_length = 0.10

-- ==========================================
-- CURSOR EFFECTS
-- ==========================================

vim.g.neovide_cursor_vfx_mode = 'none'

-- ==========================================
-- TEXT RENDERING
-- ==========================================

vim.g.neovide_text_gamma = 0.0
vim.g.neovide_text_contrast = 0.5

-- ==========================================
-- ZOOM
-- ==========================================

vim.g.neovide_scale_factor = 1.0

local function change_scale(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
end

-- Zoom in
vim.keymap.set('n', '<C-=>', function()
    change_scale(1.1)
end, { desc = 'Neovide Zoom In' })

-- Zoom out
vim.keymap.set('n', '<C-->', function()
    change_scale(1 / 1.1)
end, { desc = 'Neovide Zoom Out' })

-- Reset zoom
vim.keymap.set('n', '<C-0>', function()
    vim.g.neovide_scale_factor = 1.0
end, { desc = 'Neovide Reset Zoom' })

-- ==========================================
-- CLIPBOARD
-- ==========================================

local map = vim.keymap.set

map({ 'n', 'v' }, '<D-c>', '"+y')
map({ 'n', 'v' }, '<D-x>', '"+d')
map({ 'n', 'v' }, '<D-v>', '"+p')
map('i', '<D-v>', '<C-r>+')

-- ==========================================
-- FULLSCREEN
-- ==========================================

map('n', '<F11>', function()
    vim.g.neovide_fullscreen = not vim.g.neovide_fullscreen
end, { desc = 'Toggle Fullscreen' })
