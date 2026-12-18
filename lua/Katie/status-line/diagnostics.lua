local diagnostics = {}

local utils = require("Katie.status-line.utils")

local function getDiagnosticCount()
    local error_diagnostic = vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
    local warning_diagnostic = vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
    local hint_diagnostic = vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT })

    return {
        error = #error_diagnostic or 0,
        warning = #warning_diagnostic or 0,
        hint = #hint_diagnostic or 0
    }
end

local function setDiagnosticsHighlightGroup()
    local background = vim.api.nvim_get_hl(0, { name = "StatusLineNC", link = false }).bg

    local red    = vim.api.nvim_get_hl(0, { name = "Red", link = false }).fg
    local yellow = vim.api.nvim_get_hl(0, { name = "Yellow", link = false }).fg
    local purple = vim.api.nvim_get_hl(0, { name = "Purple", link = false }).fg
    local green  = vim.api.nvim_get_hl(0, { name = "Green", link = false }).fg

    vim.api.nvim_set_hl(0, "KatieStatisLineErrorDiag", {
        fg = utils.nvimHighlightToHex(red),
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })

    vim.api.nvim_set_hl(0, "KatieStatisLineWarnDiag", {
        fg = utils.nvimHighlightToHex(yellow),
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })

    vim.api.nvim_set_hl(0, "KatieStatisLineHintDiag", {
        fg = utils.nvimHighlightToHex(purple),
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })

    vim.api.nvim_set_hl(0, "KatieStatisLineOkDiag", {
        fg = utils.nvimHighlightToHex(green),
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })
end

local function setDiagnosticEndHighloghtGroup()
    local forground = vim.api.nvim_get_hl(0, { name = "StatusLineNC", link = false }).bg

    vim.api.nvim_set_hl(0, "KatieStatisLineDiagEnd", {
        fg = utils.nvimHighlightToHex(forground)
    })
end

function diagnostics.get()
    local diagnostic_count = getDiagnosticCount()

    setDiagnosticsHighlightGroup()
    setDiagnosticEndHighloghtGroup()

    local diagnostic_end = string.format("%%#KatieStatisLineDiagEnd#")

    if diagnostic_count.error == 0 and diagnostic_count.warning == 0 and diagnostic_count.hint == 0 then
        return diagnostic_end .. string.format("%%#KatieStatisLineOkDiag#   ")
    end

    local error_string   = string.format("%%#KatieStatisLineErrorDiag#  %d", diagnostic_count.error)
    local warning_string = string.format("%%#KatieStatisLineWarnDiag#  %d", diagnostic_count.warning)
    local hint_string    = string.format("%%#KatieStatisLineHintDiag# 󰍉 %d ", diagnostic_count.hint)

    return diagnostic_end .. error_string .. warning_string .. hint_string
end

return diagnostics
