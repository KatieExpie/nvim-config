---@brief
--- Things relating to directories

local directory = {}

---@class KFEDirectory
---@field workspace string?

---@type KFEDirectory
local paths = {
    workspace = nil
}

--- Gets paths listed om directory.paths
function directory.getPaths()
    directory.paths.workspace = vim.fn.getcwd()
end

return directory
