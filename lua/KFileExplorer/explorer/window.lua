---@brief
--- The window of the user will look over

local config = require("KFileExplorer.config")
local directory = require("KFileExplorer.directory")

local window = {}

---@class KFEWindow
---@field x_pos integer
---@field y_pos integer
---@field normal_hl string
---@field border_hl string
---@field title_hl string
---@field namespace table?
---@field lines_written integer

---@type KFEWindow
window.information = {
    x_pos = 0,
    y_pos = 0,

    normal_hl = "NormalFloat:KFENormal",
    border_hl = "FloatBorder:KFEBorder",
    title_hl = "FloatTitle:KFEBorder",

    namespace = nil,
    lines_written = 0,
}

--- Sets the windows x position
---@param position_arg "center"|"left"|"right" the position argument
---@returns integer
local function setXPos(position_arg)
    local position = 0

    if position_arg == "center" then
        position = math.floor((vim.o.columns - config.current_configuration.window_width) / 2)
    elseif position_arg == "left" then
        position = 0
    elseif position_arg == "right" then
        position = math.floor((vim.o.columns - config.current_configuration.window_width))
    end

    return position
end

--- Formats the hl_options in window information
---@param window_information KFEWindow the window information
---@return string
local function formatHLOptions(window_information)
    return window_information.normal_hl .. ","
        .. window_information.border_hl .. ","
        .. window_information.title_hl
end

--- Sets the window options
---@param nvim_window table the window
local function setOptions(nvim_window)
    vim.api.nvim_set_option_value("winhl", formatHLOptions(window.information), { win = nvim_window })
end

--- Captures the mouse in the current window
---@param nvim_window table
local function captureMouse(nvim_window)
    local normal_mouse_state = vim.o.mouse
    vim.o.mouse = ""

    vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(nvim_window),
        once = true,
        callback = function()
            vim.o.mouse = normal_mouse_state
        end
    })
end

--- Opens the window
---@param buffer table a vim buffer
function window.open(buffer)
    window.information.x_pos = setXPos(config.current_configuration.window_position)
    window.information.y_pos = math.floor((vim.o.lines - config.current_configuration.window_height) / 2)

    window.information.namespace = vim.api.nvim_create_namespace("KFENamespace")

    local nvim_window = vim.api.nvim_open_win(buffer, true, {
        relative = "editor",

        title = " File Explorer ",
        title_pos = "center",

        width = config.current_configuration.window_width,
        height = config.current_configuration.window_height,

        col = window.information.x_pos,
        row = window.information.y_pos,

        style = "minimal",
        border = "rounded"
    })

    setOptions(nvim_window)

    window.setModifiable(buffer, false)
    captureMouse(nvim_window)
end

--- Sets weather the window is modidiable
---@param is_modidiable boolean
function window.setModifiable(buffer, is_modidiable)
    vim.bo[buffer].modifiable  = is_modidiable
end

--- Appends to the windows buffer
---@param buffer table the buffer id
---@param text string? the text to put on the buffer
---@param highlight_group string the highlight group used for the text
function window.appendToWindow(buffer, text, highlight_group)
    vim.api.nvim_buf_set_extmark(
        buffer,
        window.information.namespace,
        window.information.lines_written,
        0,
        {
            virt_text = {
                {text, highlight_group}
            }
        })

    window.information.lines_written = window.information.lines_written + 1
end

function window.clearWindow(buffer)
    vim.api.nvim_buf_clear_namespace(buffer, window.information.namespace, 0, -1)
    vim.api.nvim_buf_set_lines(buffer, 0, -1, false, {})
    window.information.lines_written = 0
end

--- Draws the contents of the window
---@param buffer table the buffer to draw contents to
function window.drawContents(buffer)
    window.setModifiable(buffer, true)

    window.appendToWindow(buffer, directory.getWorkspaceFolderName(), "KFEWorkspaceName")

    window.setModifiable(buffer, false)
end

return window
