local path = {}

function path.get()
    local file_name = vim.fn.expand("%:t")
    local file_dir = vim.fn.expand("%:p:h")

    if #file_dir <= 50 then
        return string.format("%%#StatusLine# %s\\%s", file_dir, file_name)
    end

    local shortend_path = vim.fn.pathshorten(
        vim.fn.fnamemodify(file_dir, ":~"))

    return string.format("%%#StatusLine# %s/%s", shortend_path, file_name)
end

return path
