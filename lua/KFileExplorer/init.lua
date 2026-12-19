local function open_window()
    local buffer = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_lines(buffer, 0, -1, false, { "Test" })
    vim.bo[buffer].modifiable = false

    local width = 120
    local height = 40

    local col = math.floor((vim.o.columns - width) / 2)
    local row = math.floor((vim.o.lines - height) / 2)

    local window = vim.api.nvim_open_win(buffer, true, {
        relative = "editor",
        width = width,
        height = height,
        col = col,
        row = row,
        style = minimal,
        border = "rounded"
    })

    vim.api.nvim_set_option_value("number", false, { win = window })
    vim.api.nvim_set_option_value("relativenumber", false, { win = window })
    vim.api.nvim_set_option_value("fillchars", "eob: ", { win = window })
    vim.api.nvim_set_option_value("winhighlight", "NormalFloat:Normal,FloatBorder:Normal", { win = window })
end

vim.keymap.set("n", "<leader>tt", function() open_window() end)
