-- ~/.config/nvim/colors/sunset.lua

-- 1. Standard boilerplate to clear existing highlights
if vim.g.colors_name then
  vim.cmd('hi clear')
  if vim.fn.exists('syntax_on') then
    vim.cmd('syntax reset')
  end
end
-- 2. Call mini.base16 with your Ghostty palette
require('mini.base16').setup({
  palette = {
    -- UI SHADES (Backgrounds/Foregrounds)
    base00 = '#1a1a1a', -- Default Background
    base01 = '#1f1f1f', -- Lighter Background
    base02 = '#3a3a3a', -- Selection Background
    base03 = '#777777', -- Comments
    base04 = '#cdcdcd', -- Dark Foreground
    base05 = '#dcdcdc', -- Default Foreground
    base06 = '#e0e0e0', -- Light Foreground
    base07 = '#eeeeee', -- Light Background

    -- ACCENT COLORS
    base08 = '#ee7f7d', -- Red variables
    base09 = '#f1ae80', -- Peach integers/bools
    base0A = '#efd480', -- Yellow classes
    base0B = '#b9d379', -- Green strings
    base0C = '#8ed0dc', -- Cyan regex
    base0D = '#70b2e2', -- Blue functions
    base0E = '#fca96d', -- Orange keywords
    base0F = '#e17fb7', -- Bright Yellow extras
    -- base0F = '#f5d264', -- Bright Yellow extras
  },
  use_cterm = true -- Match terminal colors
})

-- 3. Set the global name (Crucial step!)
vim.g.colors_name = 'sunset'
