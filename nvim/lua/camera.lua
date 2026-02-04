local M = {}
local api = vim.api
local ns_id = api.nvim_create_namespace("iso_grain_effect")
local group_id = api.nvim_create_augroup("IsoCamEvents", { clear = true })

-- State management
M.state = {
    original_normal = nil,
    current_iso = 100,
    is_active = false,
}

-- --- 1. Color Math (The "Filmic" Update) ---

local function to_rgb(color)
    local hex = color
    if type(color) == "string" then hex = tonumber(color:gsub("#", ""), 16) end
    if not hex then return { r = 0, g = 0, b = 0 } end
    return {
        r = bit.rshift(hex, 16),
        g = bit.band(bit.rshift(hex, 8), 0xFF),
        b = bit.band(hex, 0xFF),
    }
end

local function to_hex(rgb)
    local r = math.floor(math.min(255, math.max(0, rgb.r)))
    local g = math.floor(math.min(255, math.max(0, rgb.g)))
    local b = math.floor(math.min(255, math.max(0, rgb.b)))
    return bit.lshift(r, 16) + bit.lshift(g, 8) + b
end

local function apply_gain(rgb, iso)
    if iso <= 100 then return rgb end
    -- Logarithmic exposure curve
    local gain_factor = (math.log(iso / 100) * 15) 
    return { r = rgb.r + gain_factor, g = rgb.g + gain_factor, b = rgb.b + gain_factor }
end

-- FILM LOOK ALGORITHM
-- Instead of random RGB (confetti), we apply "Luminance Noise".
-- We preserve the color ratio but shift the brightness up or down.
local function apply_filmic_noise(rgb, intensity)
    -- Calculate a single random "grain" value
    -- We skew slightly positive to simulate sensor "hotness" at high ISO
    local luma_shift = math.random(-intensity, intensity)
    
    -- Apply the SAME shift to all channels to preserve Hue (Luminance Noise)
    -- We add a tiny bit of independent jitter (Chroma) for realism (10% of luma)
    local r_jitter = math.random(-(intensity/10), (intensity/10))
    local b_jitter = math.random(-(intensity/10), (intensity/10))

    return {
        r = rgb.r + luma_shift + r_jitter,
        g = rgb.g + luma_shift, -- Green is our anchor
        b = rgb.b + luma_shift + b_jitter,
    }
end

-- --- 2. Rendering Engine ---

-- Renders the noise extmarks on the currently visible screen area
function M.render_viewport()
    if M.state.current_iso <= 400 then return end
    
    -- Clear previous frame's noise (simulates sensor refresh)
    api.nvim_buf_clear_namespace(0, ns_id, 0, -1)

    local win = api.nvim_get_current_win()
    local first_line = vim.fn.line('w0') - 1
    local last_line = vim.fn.line('w$')
    
    -- Safety check for valid buffer
    local buf = api.nvim_win_get_buf(win)
    if not api.nvim_buf_is_valid(buf) then return end

    local lines = api.nvim_buf_get_lines(buf, first_line, last_line, false)
    
    -- Density scales with ISO (High ISO = More grainy pixels)
    -- We cap density to keep text readable
    local density = math.min(0.6, (M.state.current_iso / 40000)) 

    -- Optimization: Don't iterate every character of every line if unnecessary
    for l_idx, line in ipairs(lines) do
        local row = first_line + l_idx - 1
        local line_len = #line
        
        -- Number of "grainy" pixels to generate per line based on density
        local grain_count = math.floor(line_len * density)
        
        for _ = 1, grain_count do
            local col = math.random(0, math.max(0, line_len - 1))
            local noise_group_id = math.random(1, 10)
            
            pcall(api.nvim_buf_set_extmark, buf, ns_id, row, col, {
                end_col = col + 1,
                hl_group = 'IsoNoise' .. noise_group_id,
                priority = 10, -- Low priority so it sits "under" the cursor or selection
                strict = false
            })
        end
    end
end

-- --- 3. Core Logic ---

function M.generate_palette(iso_val, base_fg, base_bg)
    -- We generate 10 variations of "Noise"
    -- This is cached until ISO changes
    local noise_intensity = (iso_val / 100) * 3 
    
    for i = 1, 10 do
        local noisy_fg = apply_filmic_noise(base_fg, noise_intensity)
        -- We apply less noise to BG to keep it subtle
        local noisy_bg = apply_filmic_noise(base_bg, noise_intensity / 1.5)

        api.nvim_set_hl(0, 'IsoNoise' .. i, {
            fg = to_hex(noisy_fg),
            bg = to_hex(noisy_bg),
            default = true
        })
    end
end

function M.apply_iso(iso_val)
    iso_val = tonumber(iso_val) or 100
    M.state.current_iso = iso_val
    M.state.is_active = true

    if not M.state.original_normal then
        local normal = api.nvim_get_hl(0, { name = "Normal", link = false })
        M.state.original_normal = { fg = normal.fg, bg = normal.bg }
    end

    local base_fg = to_rgb(M.state.original_normal.fg)
    local base_bg = to_rgb(M.state.original_normal.bg)
    
    local new_fg = apply_gain(base_fg, iso_val)
    local new_bg = apply_gain(base_bg, iso_val)

    -- 1. Set Global Exposure
    api.nvim_set_hl(0, 'Normal', { fg = to_hex(new_fg), bg = to_hex(new_bg) })

    -- 2. Generate Noise Palette
    if iso_val > 400 then
        M.generate_palette(iso_val, new_fg, new_bg)
        M.render_viewport()
        
        -- 3. Attach Events (The "Sensor" Logic)
        -- Triggers re-render on scroll or cursor move
        api.nvim_create_autocmd({"WinScrolled", "CursorMoved", "CursorMovedI"}, {
            group = group_id,
            callback = function()
                 -- Use schedule to prevent event loop blocking
                vim.schedule(function()
                    if M.state.is_active then M.render_viewport() end
                end)
            end
        })
    else
        -- Clean up events if ISO is low
        api.nvim_clear_autocmds({ group = group_id })
        api.nvim_buf_clear_namespace(0, ns_id, 0, -1)
    end
end

function M.reset()
    M.state.is_active = false
    M.state.current_iso = 100
    if M.state.original_normal then
        api.nvim_set_hl(0, 'Normal', {
            fg = M.state.original_normal.fg,
            bg = M.state.original_normal.bg
        })
    end
    api.nvim_clear_autocmds({ group = group_id })
    api.nvim_buf_clear_namespace(0, ns_id, 0, -1)
end

function M.setup()
    api.nvim_create_user_command('ISO', function(opts)
        local val = tonumber(opts.args)
        if val then
            M.apply_iso(val)
            print("ISO set to: " .. val)
        else
            M.reset()
            print("ISO Reset")
        end
    end, { nargs = '?' })
end

return M
