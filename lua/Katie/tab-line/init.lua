local tab_line = {}

function tab_line.getTabLine()
    local tab_string = ""

    tab_string = tab_string .. require("Katie.tab-line.tab-start").get()
    tab_string = tab_string .. require("Katie.tab-line.tabs").get()

    return tab_string
end

function tab_line.setup()
    vim.o.showtabline = 2
    vim.o.tabline = "%!v:lua.require('Katie.tab-line').getTabLine()"
end

return tab_line
