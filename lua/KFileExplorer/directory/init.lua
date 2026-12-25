---@brief
--- Things relating to directories

local directory = {}

---@class KFEDirectory
---@field workspace string?

---@type KFEDirectory
directory.paths = {
    workspace = nil
}

--- Gets paths listed om directory.paths
function directory.getPaths()
    directory.paths.workspace = vim.fn.getcwd()
end

--- Gets the current workspace path
---@return string? # returns `nil` if `directory.getPaths()` isnt called before hand
function directory.getWorkspacePath()
    return directory.paths.workspace
end

--- Gets the top level folder name of the workspace
---@return string? # returns `nil` if `directory.getPaths()` isnt called before hand
function directory.getWorkspaceFolderName()
    if directory.paths.workspace == nil then
        return directory.paths.workspace
    end

    return vim.fn.fnamemodify(directory.paths.workspace, ":t")
end

return directory
