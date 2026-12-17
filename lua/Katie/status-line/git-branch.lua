local git_branch = {}

function git_branch.get()
    local branch = vim.b.gitsigns_head
    if branch == nil then
        return ""
    end

    return branch
end

return git_branch
