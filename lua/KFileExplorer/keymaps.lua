---@brief
--- The set and stone keymaps for KFE

local window = require("KFileExplorer.explorer.window")
local directory = require("KFileExplorer.directory")

local keymap = {}

---@class KFEKeymaps

function keymap.set(buffer)
    vim.keymap.set("n", "<CR>", function()
        window.setModifiable(buffer, true)

        window.clearWindow(buffer)

        window.appendToWindow(buffer, directory.getWorkspaceFolderName(), "KFEWorkspaceName")

        window.setModifiable(buffer, false)
    end, {
        buffer = buffer,
        silent = true
    })
end

return keymap
