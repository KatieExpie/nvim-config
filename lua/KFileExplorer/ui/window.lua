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
        border = "rounded"
    })

    window_private.setOptions()
    window_private.preventBufferSwitch()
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
    local previous_mouse_state = vim.o.mouse
    vim.o.mouse = ""

    vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(window.id),
        once = true,
        callback = function()
            vim.o.mouse = previous_mouse_state
        end
    })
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
    vim.api.nvim_set_option_value("winhighlight", "NormalFloat:KFileExplorerNormal,FloatBorder:KFileExplorerBorder", { win = window.id })
end

return window
