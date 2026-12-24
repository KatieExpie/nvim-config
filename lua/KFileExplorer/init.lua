---@brief
--- The main file for KFileExplorer

local config = require("KFileExplorer.config")

local kfile_explorer = {}

---@class KFileExplorer

---@param configurations table user defined configurations 
function kfile_explorer.setup(configurations)
    config.setup(configurations)
end

return kfile_explorer
