local git_changes = {}

local utils = require("Katie.status-line.utils")

local function getGitStatus()
    local status = vim.b[0].gitsigns_status_dict

    if not status then
        return nil
    end

    return {
        added = status.added or 0,
        changed = status.changed or 0,
        removed = status.removed or 0
    }
end

local function getGitChangesHighlightGroups()
    local red_forground    = vim.api.nvim_get_hl(0, { name = "Red", link = false }).fg
    local green_forground  = vim.api.nvim_get_hl(0, { name = "Green", link = false }).fg
    local yellow_forground = vim.api.nvim_get_hl(0, { name = "Yellow", link = false }).fg

    local background = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg

    vim.api.nvim_set_hl(0, "KatieStatisLineGitChangeAdd", { 
        fg = utils.nvimHighlightToHex(green_forground),
        bg = utils.nvimHighlightToHex(background), 
        bold = true 
    }) 

    vim.api.nvim_set_hl(0, "KatieStatisLineGitChangeChanged", { 
        fg = utils.nvimHighlightToHex(yellow_forground),
        bg = utils.nvimHighlightToHex(background), 
        bold = true 
    }) 

    vim.api.nvim_set_hl(0, "KatieStatisLineGitChangeRemoved", { 
        fg = utils.nvimHighlightToHex(red_forground),
        bg = utils.nvimHighlightToHex(background), 
        bold = true 
    }) 
end

function setGitChangesEndHighlightGroup()
    local forground = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg
    local background = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false }).bg 

    vim.api.nvim_set_hl(0, "KatieStatisLineGitChangeEnd", { 
        fg = utils.nvimHighlightToHex(forground),
        bg = utils.nvimHighlightToHex(background), 
        bold = true 
    }) 
end

function git_changes.get()
    if vim.b.gitsigns_head == nil then
        return ""
    end

    status = getGitStatus()
    if status == nil then
        return ""
    end

    getGitChangesHighlightGroups()
    setGitChangesEndHighlightGroup()

    local git_add    = string.format("%%#KatieStatisLineGitChangeAdd# +%d ", status.added)
    local git_change = string.format("%%#KatieStatisLineGitChangeChanged# ~%d ", status.changed)
    local git_remove = string.format("%%#KatieStatisLineGitChangeRemoved# +%d", status.removed)

    local git_changes_end = string.format("%%#KatieStatisLineGitChangeEnd#")

    if status.added == 0 and status.changed == 0 and status.removed == 0 then
        return git_changes_end .. " "
    end

    return git_add .. git_change .. git_remove .. git_changes_end
end

return git_changes
