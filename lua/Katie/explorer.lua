local explorer = require("KFileExplorer")

explorer.setup({})

-- Keymap
local actions = require("KFileExplorer.actions")

vim.keymap.set("n", "<leader>tt", function() actions.openExplorer() end)
