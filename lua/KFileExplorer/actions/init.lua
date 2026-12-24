---@brief
--- all the action that can be performed

local explorer = require("KFileExplorer.explorer")

local actions = {}

---@class KFEActions

--- Opens the explorer
function actions.openExplorer()
    explorer.open()
end

return actions
