local buffer = {}
local buffer_private = {}

function buffer.create(width, height)
    buffer.id = vim.api.nvim_create_buf(false, true)
    vim.bo[buffer.id].modifiable = false

    buffer.setWidth(width)
    buffer.setHeight(height)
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
