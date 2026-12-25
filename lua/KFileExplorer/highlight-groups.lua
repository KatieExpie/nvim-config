---@brief
--- all the highlight groups

local highlight_groups = {}

---@class KFEHighlightGroups

--- Sets up all the highlight groups
function highlight_groups.setup()
    local purple = vim.api.nvim_get_hl(0, { name = "Purple" })

    vim.api.nvim_set_hl(0, "KFENormal", { link = "Normal" })
    vim.api.nvim_set_hl(0, "KFEBorder", { link = "Grey" })

    vim.api.nvim_set_hl(0, "KFEWorkspaceName", { fg = purple.fg, underline = true })
end

return highlight_groups
