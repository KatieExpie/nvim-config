---@brief
--- Provides a way to configure the way the window looks

local config = {}

---@class KFEConfig
---@field tab_style string
---@field window_width integer
---@field window_height integer
---@field window_position "center"|"left"|"right"

---@type KFEConfig
config.current_configuration = {
    tab_style = "\t",

    -- window stuff
    window_width = 70,
    window_height = 40,
    window_position = "center"
}

--- Sets the configurations used
---@param user_configuration KFEConfig? user defined configurations
function config.setup(user_configuration)
    if user_configuration then
        config.current_configuration =
            vim.tbl_deep_extend("force", config.current_configuration, user_configuration)
    end
end

return config
