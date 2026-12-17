local ruler = {}

function setHighlightGroupEnd()
    local forground = vim.api.nvim_get_hl(0, { name = "KatieStatusLineModeEnd", link = false }).fg
    local background = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg

    vim.api.nvim_set_hl(0, "KatieStatisLineRulerEnd", { 
        fg = forground,
        bg = background, 
        bold = true 
    }) 
end

function ruler.get()
    local line = vim.fn.line(".")
    local column = vim.fn.col(".")

    setHighlightGroupEnd()

    local ruler_end = string.format("%%#KatieStatisLineRulerEnd#")
    local ruler_position = string.format("%%#KatieStatisLineMode# %d : %d ", line, column)

    return ruler_end .. ruler_position
end

return ruler
