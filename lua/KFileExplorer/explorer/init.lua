---@brief
--- The explorer

local window = require("KFileExplorer.explorer.window")
local explorer_buffer = require("KFileExplorer.explorer.buffer")

local explorere = {}

---@class KFEExplorer

--- Opens the explorere
function explorere.open()
    local buffer = explorer_buffer.create()
    window.open(buffer)
    window.drawContents(buffer)
end

return explorere
