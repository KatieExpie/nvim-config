local highlight_groups = {}

function highlight_groups.create()
    vim.api.nvim_set_hl(0, "KFileExplorerNormal", { link = "Normal" })
    vim.api.nvim_set_hl(0, "KFileExplorerBorder", { link = "Grey" })
    vim.api.nvim_set_hl(0, "KFileExplorerTitle",  { link = "Grey" })

    vim.api.nvim_set_hl(0, "KFileExplorerRoot", {
        fg = string.format("#%06x", vim.api.nvim_get_hl(0, { name = "Purple" }).fg),
        bg = string.format("#%06x", vim.api.nvim_get_hl(0, { name = "Normal" }).bg),
        underline = true
    })

    vim.api.nvim_set_hl(0, "KFileExplorerFolder", {
        fg = string.format("#%06x", vim.api.nvim_get_hl(0, { name = "Blue" }).fg),
        bg = string.format("#%06x", vim.api.nvim_get_hl(0, { name = "Normal" }).bg),
    })
end

return highlight_groups
