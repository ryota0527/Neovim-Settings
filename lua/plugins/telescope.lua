return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },

    keys = {
        { '<leader>ff', '<cmd>Telescope find_files<CR>'},
        { '<leader>fg', '<cmd>Telescope live_grep<CR>'},
        { '<leader>ft', '<cmd>Telescope grep_string<CR>'},
        { '<leader>fb', '<cmd>Telescope buffers<CR>'},
        { '<leader>fh', '<cmd>Telescope help_tags<CR>'},
        { '<leader>fs', '<cmd>Telescope lsp_document_symbols<CR>'},
        { '<leader>fS', '<cmd>Telescope lsp_workspace_symbols<CR>'},
    },

    opts = {
        defaults = {
            mappings = { n = { ["q"] = require("telescope.actions").close }},
        },
    },
}
