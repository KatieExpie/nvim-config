local git_branch = {}

local utils = require("Katie.status-line.utils")

local function setGitBranchHighlightGroup()
    local forground = vim.api.nvim_get_hl(0, { name = "Pmenu", link = false }).fg
    local background = vim.api.nvim_get_hl(0, { name = "NonText", link = false }).fg

    vim.api.nvim_set_hl(0, "KatieStatisLineGitBranch", {
        fg = utils.nvimHighlightToHex(forground),
        bg = utils.nvimHighlightToHex(background),
        bold = true
    })
end

function git_branch.get()
    local branch = vim.b.gitsigns_head
    if branch == nil then
        return ""
    end

    setGitBranchHighlightGroup()

    local full_branch = string.format("%%#KatieStatisLineGitBranch# %s", branch)

    return full_branch
end

return git_branch
