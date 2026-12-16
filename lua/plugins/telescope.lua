return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },

    keys = {
        { '<leader>ff', '<cmd>Telescope find_files<CR>'},
        { '<leader>fl', '<cmd>Telescope live_grep<CR>'},
        { '<leader>ft', '<cmd>Telescope grep_string<CR>'},
        { '<leader>fb', '<cmd>Telescope buffers<CR>'},
        { '<leader>fg', '<cmd>Telescope git_files<CR>'},
        { '<leader>fh', '<cmd>Telescope help_tags<CR>'},
        { '<leader>fs', '<cmd>Telescope lsp_document_symbols<CR>'},
        { '<leader>fS', '<cmd>Telescope lsp_workspace_symbols<CR>'},
    },

    config = function()
        local actions = require("telescope.actions")
        local action_state = require("telescope.actions.state")

        local function open_in_editor(prompt_bufnr)
            local entry = action_state.get_selected_entry()
            if not entry then
                return
            end

            local filename = entry.path or entry.filename or entry.value
            if type(filename) ~= "string" then
                return
            end

            local lnum = entry.lnum
            local col = entry.col

            actions.close(prompt_bufnr)

            local target_win = nil
            local max_col = -1

            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                local buf = vim.api.nvim_win_get_buf(win)
                local config = vim.api.nvim_win_get_config(win)

                if config.relative == "" and vim.bo[buf].filetype ~= "oil" then
                    local win_col = vim.api.nvim_win_get_position(win)[2]

                    if win_col > max_col then
                        max_col = win_col
                        target_win = win
                    end
                end
            end

            if target_win then
                vim.api.nvim_set_current_win(target_win)
                vim.cmd.edit(vim.fn.fnameescape(filename))
            else
                vim.cmd("rightbelow vsplit " .. vim.fn.fnameescape(filename))
            end

            if lnum then
                local line_count = vim.api.nvim_buf_line_count(0)
                local line = math.max(1, math.min(lnum, line_count))
                local text = vim.api.nvim_buf_get_lines(0, line - 1, line, false)[1]
                local column = math.max(0, math.min((col or 1) - 1, #text))

                vim.api.nvim_win_set_cursor(0, { line, column })
                vim.cmd("normal! zz")
            end
        end

        local function open_buffer_in_editor(prompt_bufnr)
            local entry = action_state.get_selected_entry()
            if not entry then
                return
            end

            local bufnr = entry.bufnr
            if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then
                return
            end

            actions.close(prompt_bufnr)

            -- Oil以外のウィンドウを探す
            local target_win = nil
            local max_col = -1

            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                local buf = vim.api.nvim_win_get_buf(win)
                local config = vim.api.nvim_win_get_config(win)

                if config.relative == "" and vim.bo[buf].filetype ~= "oil" then
                    local col = vim.api.nvim_win_get_position(win)[2]

                    if col > max_col then
                        max_col = col
                        target_win = win
                    end
                end
            end

            if target_win then
                vim.api.nvim_set_current_win(target_win)
            else
                vim.cmd("rightbelow vsplit")
            end

            vim.api.nvim_win_set_buf(0, bufnr)
        end

        require("telescope").setup({
            pickers = {
                find_files = {
                    mappings = {
                        i = { ["<CR>"] = open_in_editor },
                        n = {
                            ["<CR>"] = open_in_editor,
                            ["q"] = actions.close
                        },
                    },
                },
                live_grep = {
                    mappings = {
                        i = { ["<CR>"] = open_in_editor },
                        n = {
                            ["<CR>"] = open_in_editor,
                            ["q"] = actions.close
                        },
                    },
                },
                git_files = {
                    mappings = {
                        i = { ["<CR>"] = open_in_editor },
                        n = {
                            ["<CR>"] = open_in_editor,
                            ["q"] = actions.close
                        },
                    },
                },
                grep_string = {
                    mappings = {
                        i = { ["<CR>"] = open_in_editor },
                        n = {
                            ["<CR>"] = open_in_editor,
                            ["q"] = actions.close
                        },
                    },
                },
                buffers = {
                    mappings = {
                        i = {
                            ["<CR>"] = open_buffer_in_editor,
                        },
                        n = {
                            ["<CR>"] = open_buffer_in_editor,
                            ["q"] = actions.close
                        },
                    },
                },
            },
        })
    end
}
