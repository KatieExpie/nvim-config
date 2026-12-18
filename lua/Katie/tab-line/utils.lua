local utils = {}

function utils.nvimHighlightToHex(nvim_highlight)
    return string.format("#%06x", nvim_highlight)
end

return utils
