-- lua/minisunset.lua

-- 1. DEFINE THE PALETTE (Ghostty Pastels + Sunset Tweaks)
local palette = {
    -- === UI COLORS (Neutral/Warm) ===
    bg       = '#1a1a1a',
    bg_mid   = '#3a3a3a',
    bg_mid2  = '#454545',
    bg_edge  = '#101010',

    fg       = '#dcdcdc',
    fg_mid   = '#a0a0a0',
    fg_mid2  = '#555555',
    fg_edge  = '#e0e0e0',

    -- === THE "SUNSET" ACCENT ===
    -- You wanted neutral/sunset. A soft desaturated pink/purple works beautifully
    -- as a UI highlight without being "Blue".
    accent    = '#d49cd4',
    accent_bg = '#3d223d',

    -- === SYNTAX COLORS ===
    red       = '#ee7f7d', -- Errors / Deletions
    green     = '#b9d379', -- Strings (VSCode style)
    yellow    = '#efd480', -- Traits / Interface (Sunset vibe)
    orange    = '#f1ae80', -- Imports / Numbers
    blue      = '#70b2e2', -- Variables (VSCode style)
    cyan      = '#8ed0dc', -- Types / Structs (VSCode style)
    purple    = '#d49cd4', -- Keywords (VSCode style + Sunset)
    azure     = '#7eb1d7', -- Modules (Distinct from Blue)
}

-- 2. APPLY THE BASE (Let mini.hues handle the boring stuff)
require('mini.hues').apply_palette(palette)

-- 3. THE "VSCODE SUNSET" OVERRIDES
local set = vim.api.nvim_set_hl

-- === A. KEYWORDS & IMPORTS ===
-- "use", "mod", "pub" -> Orange (Sunset)
set(0, '@keyword.import', { fg = palette.orange })
set(0, '@keyword.coroutine', { fg = palette.purple }) -- "async"
set(0, '@keyword.function',  { fg = palette.purple }) -- "fn"
set(0, '@keyword',           { fg = palette.purple }) -- "if", "match", "loop"

-- === B. TYPES & MODULES (Solving the Collision) ===
-- Types (Result, Option) -> Cyan (VSCode Style)
set(0, '@type',             { fg = palette.cyan })
set(0, '@type.builtin',     { fg = palette.cyan })
set(0, '@lsp.type.struct',  { fg = palette.cyan })
set(0, '@lsp.type.enum',    { fg = palette.cyan })

-- Modules (anyhow, std) -> Yellow (distinct from Cyan Types and Orange Imports)
set(0, '@module',            { fg = palette.yellow })
set(0, '@namespace',         { fg = palette.yellow })
set(0, '@lsp.type.namespace',{ fg = palette.yellow })

-- === C. VARIABLES & FUNCTIONS ===
-- Variables -> Blue (VSCode Style)
set(0, '@variable',          { fg = palette.blue })
set(0, '@variable.parameter',{ fg = palette.blue })
set(0, '@lsp.type.variable', { fg = palette.blue })

-- Functions -> White (As requested)
set(0, '@function',         { fg = palette.fg, bold = true })
set(0, '@function.call',    { fg = palette.fg })
set(0, '@lsp.type.function',{ fg = palette.fg })

-- === D. STRINGS & LITERALS ===
-- Strings -> Green
set(0, 'String', { fg = palette.green })

-- Numbers/Booleans -> Orange or Red? Let's go Orange for sunset.
set(0, 'Number',  { fg = palette.orange })
set(0, 'Boolean', { fg = palette.orange })

-- === E. OPERATORS & PUNCTUATION ===
-- Operators (->, ::, +, =) -> Purple (to break up the white walls)
set(0, '@operator', { fg = palette.purple })

-- Punctuation ({}, ;, ,) -> Grey (Neutral, let the code shine)
set(0, '@punctuation', { fg = palette.fg_mid })
set(0, '@punctuation.delimiter', { fg = palette.fg_mid })
set(0, '@punctuation.bracket', { fg = palette.fg_mid })

-- Name it
vim.g.colors_name = 'minisunset'
