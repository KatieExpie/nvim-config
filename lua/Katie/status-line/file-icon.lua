local file_icon = {}

local utils = require("Katie.status-line.utils")

local function setIconHighlightGroup(forground)
    local background = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg

    vim.api.nvim_set_hl(0, "KatieStatisLineIcon", {
        fg = forground,
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })
end

local function setEndHilightGroup()
    local forground = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg
    local background = vim.api.nvim_get_hl(0, { name = "StatusLineNC", link = false }).bg

    vim.api.nvim_set_hl(0, "KatieStatisLineIconEnd", {
        fg = utils.nvimHighlightToHex(forground),
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })
end

function file_icon.get()
    local file_type = vim.bo.filetype or "markdown"
    local icon, hl = MiniIcons.get("filetype", file_type)

	local forground = vim.api.nvim_get_hl(0, { name = hl, link = false }).fg
    setIconHighlightGroup(utils.nvimHighlightToHex(forground));
    setEndHilightGroup()

    local icon_end = string.format("%%#KatieStatisLineIconEnd#")
    local icon_string = string.format("%%#KatieStatisLineIcon# %s  ", icon)

    return icon_end .. icon_string
end

return file_icon
