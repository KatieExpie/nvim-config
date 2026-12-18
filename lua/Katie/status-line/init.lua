local StatusLine = {}

function StatusLine.getStatusLine() 
    return table.concat({
        require("Katie.status-line.mode").get(),
        require("Katie.status-line.git-branch").get(),
        require("Katie.status-line.git-changes").get(),
        require("Katie.status-line.path").get(),
        "%#StatusLine#",
        "%=",
        require("Katie.status-line.diagnostics").get(),
        require("Katie.status-line.file-icon").get(),
        require("Katie.status-line.ruler").get(),
    })
end

function StatusLine.setup()
    vim.opt.laststatus = 3
    vim.opt.showmode = false
    vim.o.statusline = "%!v:lua.require('Katie.status-line').getStatusLine()"
end

return StatusLine
