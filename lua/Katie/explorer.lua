local explorer = require("KFileExplorer")

-- configuration
local explorer_config = require("KFileExplorer.config")

---@type KFEConfig
local config = {
    tab_style = explorer_config.current_configuration.tab_style,

    window_width = explorer_config.current_configuration.window_width,
    window_height = explorer_config.current_configuration.window_height,
    window_position = explorer_config.current_configuration.window_position,
}

explorer.setup(config)

-- Keymap
local actions = require("KFileExplorer.actions")

vim.keymap.set("n", "<leader>tt", function() actions.openExplorer() end)
