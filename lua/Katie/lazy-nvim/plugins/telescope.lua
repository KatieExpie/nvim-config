return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
   },

    config = function()
        local telescope = require("telescope.builtin")

        vim.keymap.set("n", "<leader>ff", telescope.find_files)
        vim.keymap.set("n", "<leader>fg", telescope.live_grep)
        vim.keymap.set("n", "<leader>gg", telescope.git_files)
    end
}
