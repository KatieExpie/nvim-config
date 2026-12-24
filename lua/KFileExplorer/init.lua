---@brief
--- The main file for KFileExplorer

local highlight_groups = require("KFileExplorer.highlight-groups")
local directory = require("KFileExplorer.directory")
local config = require("KFileExplorer.config")

local kfile_explorer = {}

---@class KFileExplorer

---@param configurations table user defined configurations 
function kfile_explorer.setup(configurations)
    highlight_groups.setup()
    directory.getPaths()

    config.setup(configurations)
end

return kfile_explorer
