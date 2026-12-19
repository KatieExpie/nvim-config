local highlight_groups = {}

function highlight_groups.create()
    vim.api.nvim_set_hl(0, "KFileExplorerNormal", { link = "Normal" })
    vim.api.nvim_set_hl(0, "KFileExplorerBorder", { link = "Grey" })
end

return highlight_groups
