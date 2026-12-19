local highlight_groups = {}

function highlight_groups.create()
    vim.api.nvim_set_hl(0, "KFileExplorerNormal", { links = "Normal" })
    vim.api.nvim_set_hl(0, "KFileExplorerBorder", { links = "Grey" })
end

return highlight_groups
