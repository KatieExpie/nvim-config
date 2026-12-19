local window = {}
local window_private = {}

function window.create(buffer, width, height)
    window_private.setWidth(width)
    window_private.setHeight(height)

    window_private.calculateRowAndColumnPos()

    window.id = vim.api.nvim_open_win(buffer.id, true, {
        relative = "editor",
        width = window_private.getWidth(),
        height = window_private.getHeight(),
        col = window_private.getColPos(),
        row = window_private.getRowPos(),
        style = "minimal",
        border = "rounded",
        title = " File Explorere ",
        title_pos = "center"
    })

    window_private.setOptions()
    window_private.preventBufferSwitch()
    window_private.createHiglightNamespace()
    window_private.line_amount = 0

    window_private.onColose()
end

function window.printFileTable(file_table)
    for index = 1, #file_table do
        window.appendText(file_table[index].text, file_table[index].highlight_group)
    end
end

function window.appendText(text, highlight_group)
    local buffer_id = vim.api.nvim_win_get_buf(window.id)

    vim.bo[buffer_id].modifiable = true
    vim.api.nvim_buf_set_lines(buffer_id, window_private.line_amount, window_private.line_amount, false, { text })
    vim.api.nvim_buf_set_extmark(buffer_id, window_private.highlight_namespace, window_private.line_amount, 0, {
        end_col = #text,
        hl_group = highlight_group
    })
    vim.bo[buffer_id].modifiable = false

    window_private.line_amount = window_private.line_amount + 1
end

function window.clearText()
    local buffer_id = vim.api.nvim_win_get_buf(window.id)

    vim.bo[buffer.id].modifiable = true
    vim.api.nvim_buf_set_lines(buffer_id, 0, -1, false, {})
    vim.bo[buffer.id].modifiable = false

    window_private.line_amount = 0
end

function window_private.onColose()
    vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(window.id),
        once = true,
        callback = function()
            vim.fn.clearmatches()
            vim.o.mouse = window_private.previous_mouse_state
        end
    })
end

function window_private.calculateRowAndColumnPos()
    local width = window_private.getWidth()
    local height = window_private.getHeight()

    if width == nil or height == nil then
        window_private.row_position = 0
        window_private.col_position = 0
        return
    end

    window_private.row_position = math.floor((vim.o.lines - height) / 2)
    window_private.col_position = math.floor((vim.o.columns - width) / 2)
end

function window_private.preventBufferSwitch()
    window_private.previous_mouse_state = vim.o.mouse
    vim.o.mouse = ""
end

function window_private.createHiglightNamespace()
    window_private.highlight_namespace = vim.api.nvim_create_namespace("KFileManagerHighlight")
end

function window_private.getWidth()
    return window_private.width
end

function window_private.getHeight()
    return window_private.height
end

function window_private.getRowPos()
    return window_private.row_position
end

function window_private.getColPos()
    return window_private.col_position
end

function window_private.setWidth(width)
    window_private.width = width
end

function window_private.setHeight(height)
    window_private.height = height
end

function window_private.setOptions()
    vim.api.nvim_set_option_value("number", false, { win = window.id })
    vim.api.nvim_set_option_value("relativenumber", false, { win = window.id })
    vim.api.nvim_set_option_value("fillchars", "eob: ", { win = window.id })

    vim.api.nvim_set_option_value("winhighlight",
        "NormalFloat:KFileExplorerNormal,FloatBorder:KFileExplorerBorder,FloatTitle:KFileExplorerTitle",
        { win = window.id })
end

return window
