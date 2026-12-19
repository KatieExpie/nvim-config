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

    local file_tree = path.tree.getTree(path.getProjectRootPath())
    for index = 1, #file_tree.directory do
        local directory_text = string.format("\t%s", file_tree.directory[index].name)
        ui.window.appendText(directory_text, file_tree.directory[index].highlight_group)
    end
    for index = 1, #file_tree.file do
        local file_text = string.format("\t%s", file_tree.file[index].name)
        ui.window.appendText(file_text, file_tree.file[index].highlight_group)
    end
end

-- Temp setup

setup({})
vim.keymap.set("n", "<leader>tt", function() browse_files() end)
