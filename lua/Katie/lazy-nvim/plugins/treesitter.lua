return {
    "https://github.com/nvim-treesitter/nvim-treesitter",

    init = function()
        local file_types = {
            "lua",
            "vim",
            "vimdoc",
            "markdown",
            "markdown_inline",
            "gitignore",
            "c",
            "cpp",
            "json"
        }

        local group = vim.api.nvim_create_augroup("KatieTreesitter", { clear = true })
        vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
            group = group,

            callback = function()
                if vim.bo.buftype ~= "" then 
                    return
                end

                pcall(vim.treesitter.start, 0)
            end
        })

        vim.api.nvim_create_autocmd("User", {
            group = group,

            pattern = "VeryLazy",
            once = true,

            callback = function()
                require("nvim-treesitter").install(file_types)
            end
        })
    end
}
