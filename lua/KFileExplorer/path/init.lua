local path = {}
local path_private = {}

function path.setProjectRootPath(root_path)
    path_private.root = root_path
end

function path.getProjectRootPath()
    return path_private.root
end

return path
