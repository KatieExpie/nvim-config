local tree = {}
local tree_private = {}

tree_private.file_tree = {}

function tree.getTree(directory)
    tree_private.file_tree.directory = {}
    tree_private.file_tree.file = {}

    for name, type in vim.fs.dir(directory) do
        if type == "directory" then
            table.insert(tree_private.file_tree.directory, {
                name = name,
                highlight_group = "KFileExplorerFolder"
            })
        else
            table.insert(tree_private.file_tree.file, {
                name = name,
                highlight_group = "Normal"
            })
        end
    end

    return tree_private.file_tree
end

return tree
