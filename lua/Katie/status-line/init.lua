local StatusLine = {}

function StatusLine.getStatusLine() 
    return table.concat({
        require("Katie.status-line.mode").get(),
        require("Katie.status-line.path").get(),
        "%#StatusLine#"
    })
end

function StatusLine.setup()
    vim.opt.laststatus = 3
    vim.opt.showmode = false
    vim.o.statusline = "%!v:lua.require('Katie.status-line').getStatusLine()"
end

return StatusLine
