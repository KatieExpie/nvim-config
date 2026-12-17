local mode = {}

local utils = require("Katie.status-line.utils")

local nvim_mode_icon = {
    n       = "NORMAL  ",
    nt      = "NORMAL  ",
    i       = "INSERT  ",
    v       = "VISUAL  ",
    V       = "VISUAL  ",
    ["\22"] = "VISUAL  ",
    c       = "COMMAND ",
    t       = "TERMINAL",
    R       = "RRPLACE "
}

local nvim_mode_colors = {
    n       = vim.api.nvim_get_hl(0, { name = "Red",    link = false }).fg,
    nt      = vim.api.nvim_get_hl(0, { name = "Red",    link = false }).fg,
    i       = vim.api.nvim_get_hl(0, { name = "Green",  link = false }).fg,
    v       = vim.api.nvim_get_hl(0, { name = "Blue",   link = false }).fg,
    V       = vim.api.nvim_get_hl(0, { name = "Blue",   link = false }).fg,
    ["\22"] = vim.api.nvim_get_hl(0, { name = "Blue",   link = false }).fg,
    c       = vim.api.nvim_get_hl(0, { name = "Orange", link = false }).fg,
    t       = vim.api.nvim_get_hl(0, { name = "Purple", link = false }).fg,
    R       = vim.api.nvim_get_hl(0, { name = "Orange", link = false }).fg,

    error = vim.api.nvim_get_hl(0, { name = "Error", link = false }).fg
}

local function setModeColor(color)
    vim.api.nvim_set_hl(0, "KatieStatisLineMode", { 
        fg = "#000000",
        bg = utils.nvimHighlightToHex(color), 
        bold = true 
    })
end

local function determineBGColor()
	local background = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg 
	local fallback_background = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false }).bg
	
	if vim.b.gitsigns_head == nil then
        return utils.nvimHighlightToHex(fallback_background)
    end

    return utils.nvimHighlightToHex(background)
end

local function setEndColor(color) 
    local background = vim.api.nvim_get_hl(0, { name = "Pmenu", link = false }).fg 
	local fallback_background = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false }).fg

    vim.api.nvim_set_hl(0, "KatieStatusLineModeEnd", {
        fg = utils.nvimHighlightToHex(color), 
        bg = determineBGColor()
    })
end

function mode.get()
    local current_mode = vim.api.nvim_get_mode().mode
    setModeColor(nvim_mode_colors[current_mode] or nvim_mode_colors["error"])
    setEndColor(nvim_mode_colors[current_mode] or nvim_mode_colors["error"])

    local mode_string = string.format(
        "%%#KatieStatisLineMode#  󰄛 %s ", 
        nvim_mode_icon[current_mode] or current_mode)

    local mode_end = string.format("%%#KatieStatusLineModeEnd#")

    return mode_string .. mode_end
end

return mode
