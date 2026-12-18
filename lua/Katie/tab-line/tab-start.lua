local tab_start = {}

local utils = require("Katie.tab-line.utils")

local function setTabSetartHighlightGroup()
    local start_color = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
    vim.api.nvim_set_hl(0, "KatieTabLineStart", {
        fg = utils.nvimHighlightToHex(start_color),
    })
end

function tab_start.get()
    local window_ID = vim.api.nvim_get_current_win()
    local status_col_width = vim.fn.getwininfo(window_ID)[1].textoff

    setTabSetartHighlightGroup()

    local tab_line_string = ""
    for _ = 1, status_col_width do
        tab_line_string = tab_line_string .. string.format("%%#KatieTabLineStart#█")
    end

    return tab_line_string
end

return tab_start
