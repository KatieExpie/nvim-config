local tabs = {}

local utils = require("Katie.tab-line.utils")

local function setCurrentTabEndHighlightGroup()
	local forground = vim.api.nvim_get_hl(0, { name = "TabLine", link = false }).bg
	local background = vim.api.nvim_get_hl(0, { name = "TabLineFill", link = false }).bg

    vim.api.nvim_set_hl(0, "KatieTabLineCurrentEnd", {
        fg = utils.nvimHighlightToHex(forground),
        bg = utils.nvimHighlightToHex(background)
    })
end

local function createCurrentTab(index, file_name)
    local tab = ""

    tab = tab .. "%#TabLine#"

    -- make the tab interactable
    tab = tab .. "%" .. index .. "T"

    -- construct tab string
    tab = tab .. " " .. file_name .. " %#KatieTabLineCurrentEnd#%#TabLineFill#"

    return tab
end

local function createUnselectedTab(index, file_name)
    local tab = ""

    tab = tab .. "%#TabLineFill#"

    -- make the tab interactable
    tab = tab .. "%" .. index .. "T"

    -- construct tab string
    tab = tab .. " " .. file_name .. " |%#TabLineFill#"

    return tab
end

function tabs.get()
    local tabs_string = ""

    local current_tab = vim.fn.tabpagenr()
    local total_tabs = vim.fn.tabpagenr("$")

    setCurrentTabEndHighlightGroup()

    for index = 1, total_tabs do
        local window_number = vim.fn.tabpagewinnr(index)
        local buffer_list = vim.fn.tabpagebuflist(index)
        local buffer_number = buffer_list[window_number]
        local buffer_name = vim.fn.bufname(buffer_number)

        local file_name = buffer_name ~= "" and vim.fn.fnamemodify(buffer_name, ":t") or "[No Name]"
        local folder_name = file_name ~= "" and vim.fn.fnamemodify(buffer_name, ":p:h:t") or ""

        if file_name == "[No Name]" then
            file_name = file_name
        else
            file_name = folder_name .. "/" .. file_name
        end

        if index == current_tab then
            tabs_string = tabs_string .. createCurrentTab(index, file_name)
        else
            tabs_string = tabs_string .. createUnselectedTab(index, file_name)
        end

    end

    return tabs_string
end

return tabs
