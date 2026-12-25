---@brief
--- A complex representation of the currently shown file tree
--[[
    {
        {
            type = dir,
            name = "name",
            show_children = false,
            {}
        },
        {
            type = dir,
            name = "name2",
            show_children = true,
            {
                {
                    type = dir,
                    name = "name",
                    show_children = false,
                },
                {
                    type = file,
                    name = "name"
                }
            }
        },
        {
            type = file,
            name = "name",
        }
    }
--]]

local complex_tree_type = require("KFileExplorer.directory.complex_tree.type")

local complex_tree = {}

---@class KFEComplexTreeFile
---@field type ComplexTreeType
---@field name string

---@class KFEComplexTreeDir
---@field type ComplexTreeType
---@field name string
---@field show_children boolean
---@field [integer] KFEComplexTreeDir | KFEComplexTreeFile

---@class KFEComplexTree
---@field [integer] KFEComplexTreeDir | KFEComplexTreeFile

function complex_tree.makeFromDirectory(directory)
    ---@type KFEComplexTree
    local tree = {}

    for name, type in vim.fs.dir(directory) do
        if type == "directory" then
            ---@type KFEComplexTreeDir
            table.insert(tree, {
                type = complex_tree_type.directory,
                name = name,
                show_children = false,
                {}
            })
        end
    end

    for name, type in vim.fs.dir(directory) do
        if type == "file" then
            ---@type KFEComplexTreeFile
            table.insert(tree, {
                type = complex_tree_type.file,
                name = name,
            })
        end
    end

    return tree
end

return complex_tree
