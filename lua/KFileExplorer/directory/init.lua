---@brief
--- Things relating to directories

local directory = {}

---@class KFEDirectory
---@field workspace string

---@type KFEDirectory
directory.paths = {
    workspace = ""
}

--- Gets paths listed om directory.paths
function directory.getPaths()
    directory.paths.workspace = vim.fn.getcwd()
end

return directory
