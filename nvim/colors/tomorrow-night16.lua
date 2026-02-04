if vim.g.colors_name then
  vim.cmd('hi clear')
  if vim.fn.exists('syntax_on') then
    vim.cmd('syntax reset')
  end
end

require('mini.base16').setup({
  palette = {
    -- UI SHADES (Backgrounds/Foregrounds)
    base00 = '#1d1f21', -- Default Background
    base01 = '#282a2e', -- Lighter Background
    base02 = '#373b41', -- Selection Background
    base03 = '#969896', -- Comments
    base04 = '#b4b7b4', -- Dark Foreground
    base05 = '#c5c8c6', -- Default Foreground
    base06 = '#e0e0e0', -- Light Foreground
    base07 = '#eeeeee', -- Light Background

    -- ACCENT COLORS
    base08 = '#cc6666', -- Red variables
    base09 = '#de935f', -- Peach integers/bools
    base0A = '#f0c674', -- Yellow classes
    base0B = '#b5bd68', -- Green strings
    base0C = '#8abeb7', -- Cyan regex
    base0D = '#81a2be', -- Blue functions
    base0E = '#b294bb', -- Orange keywords
    base0F = '#a3685a', -- Bright Yellow extras
  },
  use_cterm = true -- Match terminal colors
})

-- 3. Set the global name (Crucial step!)
vim.g.colors_name = 'sunset'
