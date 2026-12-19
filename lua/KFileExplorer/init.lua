local highlight_groups = require("KFileExplorer.highlight-groups")
local ui = require("KFileExplorer.ui")
local path = require("KFileExplorer.path")

local function setup(config)
    _ = config

    highlight_groups.create()
    path.setProjectRootPath(vim.fn.getcwd())
end

local function browse_files()
    ui.buffer.create(85, 37)

    ui.window.create(ui.buffer, ui.buffer.getWidth(), ui.buffer.getHeight())

    local project_name = path.getProjectRootPath() ~= "" and vim.fn.fnamemodify(path.getProjectRootPath(), ":p:h:t") or ""
    local project_title = string.format("󰋜 %s", project_name)

    ui.window.appendText(project_title, "KFileExplorerRoot")
end

-- Temp setup

setup({})
vim.keymap.set("n", "<leader>tt", function() browse_files() end)
