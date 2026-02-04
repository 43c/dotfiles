-- lua/sunset.lua

-- 1. DEFINE THE PALETTE
local palette = {
    bg       = '#1a1a1a',
    bg_mid   = '#3a3a3a',
    bg_mid2  = '#454545',
    bg_edge  = '#101010',
    bg_edge2 = '#050505',

    fg       = '#dcdcdc',
    fg_mid   = '#a0a0a0',
    fg_mid2  = '#555555',
    fg_edge  = '#e0e0e0',
    fg_edge2 = '#eeeeee',

    accent    = '#dcdcdc',
    accent_bg = '#2a2a2a',

    red       = '#ee7f7d',
    red_bg    = '#451e1e',

    green     = '#b9d379',
    green_bg  = '#2d3815',

    yellow    = '#efd480',
    yellow_bg = '#3d3415',

    orange    = '#f1ae80',
    orange_bg = '#452a18',

    cyan      = '#8ed0dc',
    cyan_bg   = '#183840',

    azure     = '#7eb1d7',
    azure_bg  = '#162c3e',

    blue      = '#70b2e2',
    blue_bg   = '#15253d',

    purple    = '#d49cd4',
    purple_bg = '#3d223d',

    sunset1 = '#c2c3f2',
    sunset2 = '#cab8d8',
    sunset3 = '#ecc4d5',
    sunset4 = '#fedce2',
    sunset5 = '#ffeae5',

    greenish = '#029c81',
    borble = '#8daaf6',
    pink = '#f29dd0',
}

require('mini.hues').apply_palette(palette)

local set = vim.api.nvim_set_hl
set(0, 'Comment', { fg = palette.fg_mid, italic = true })

set(0, '@variable',          { fg = palette.fg })
set(0, 'Identifier',          { fg = palette.fg })
set(0, 'Delimiter',          { fg = palette.yellow })
set(0, '@parameter',          { fg = palette.fg })
set(0, 'Constant',          { fg = palette.orange })
set(0, 'Operator',          { fg = palette.red })
set(0, '@function',          { fg = palette.yellow })
set(0, 'Function',          { fg = palette.yellow })
set(0, 'Special',          { fg = palette.pink })
set(0, 'PreProc',          { fg = palette.cyan })

set(0, '@lsb.mod.library.rust',  { fg = palette.red })
set(0, '@type',                  { fg = palette.blue })
set(0, 'Type',                   { fg = palette.blue })

set(0, '@keyword', { fg = palette.purple })

vim.g.colors_name = 'thisandthat'
