local buffer = {}
local buffer_private = {}

function buffer.create(width, height)
    buffer.id = vim.api.nvim_create_buf(false, true)
    vim.bo[buffer.id].modifiable = false

    buffer.setWidth(width)
    buffer.setHeight(height)
end

function buffer.set(text)
    vim.bo[buffer.id].modifiable = true
    vim.api.nvim_buf_set_lines(
        buffer.id,
        0, -1,
        false,
        text)
    vim.bo[buffer.id].modifiable = false
end

function buffer.append(text)
    vim.bo[buffer.id].modifiable = true
    vim.api.nvim_buf_set_lines(
        buffer.id,
        -1, -1,
        false,
        text)
    vim.bo[buffer.id].modifiable = false
end

function buffer.clear()
    vim.bo[buffer.id].modifiable = true
    vim.api.nvim_buf_set_lines(
        buffer.id,
        0, -1,
        false,
        { })
    vim.bo[buffer.id].modifiable = false
end

function buffer.getWidth()
    return buffer_private.width
end

function buffer.getHeight()
    return buffer_private.height
end

function buffer.setWidth(width)
    buffer_private.width = width
end

function buffer.setHeight(height)
    buffer_private.height = height
end

return buffer
