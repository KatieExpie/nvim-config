---@brief
--- A new buffer for the explorer window

local explorer_buffer = {}

---@class KFEBuffer

--- Creates a simple buffer
---@return table
function explorer_buffer.create()
    return vim.api.nvim_create_buf(false, true)
end

return explorer_buffer
