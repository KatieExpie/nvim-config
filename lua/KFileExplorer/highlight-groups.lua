---@brief
--- all the highlight groups

local highlight_groups = {}

---@class KFEHighlightGroups

--- Sets up all the highlight groups
function highlight_groups.setup()
    vim.api.nvim_set_hl(0, "KFENormal", { link = "Normal" })
    vim.api.nvim_set_hl(0, "KFEBorder", { link = "Grey" })
end

return highlight_groups
