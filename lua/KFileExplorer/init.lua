local highlight_groups = require("KFileExplorer.highlight-groups")

local ui = require("KFileExplorer.ui")

local function setup(config)
    _ = config

    highlight_groups.create()
end

local function browse_files()
    ui.buffer.create(85, 37)
    ui.buffer.set({ "Test" })

    ui.window.create(ui.buffer, ui.buffer.getWidth(), ui.buffer.getHeight())
end

-- Temp setup

setup({})
vim.keymap.set("n", "<leader>tt", function() browse_files() end)
