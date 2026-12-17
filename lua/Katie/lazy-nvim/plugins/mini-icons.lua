return {
    "nvim-mini/mini.icons",

    init = function()
        require("mini.icons").setup({})
        MiniIcons.mock_nvim_web_devicons()
    end
}
