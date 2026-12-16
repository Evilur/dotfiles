return {
    'nvimdev/dashboard-nvim',
    event = 'VimEnter',
    dependencies = { {'nvim-tree/nvim-web-devicons'}},
    config = function()
        require('dashboard').setup {
            theme = 'doom',
            disable_move = true,
            shortcut_type = 'letter',
            shuffle_letter = false,
            change_to_vcs_root = false,
            config = {
                header = {
                    [[                                                         ]],
                    [[ ███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗ ]],
                    [[ ████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║ ]],
                    [[ ██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║ ]],
                    [[ ██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║ ]],
                    [[ ██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║ ]],
                    [[ ╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝ ]],
                    [[                                                         ]],
                },
                week_header = { enable = false },
                disable_move = true,
                center = {
                    {
                        action = 'ene | startinsert',
                        desc = ' New file',
                        icon = ' ',
                        key = 'n'
                    },
                    {
                        action = 'OpenRecent file',
                        desc = ' Recently opened files',
                        icon = ' ',
                        key = 'r'
                    },
                    {
                        action = 'Yazi',
                        desc = ' Open file or directory',
                        icon = ' ',
                        key = 'o'
                    },
                    {
                        action = 'OpenRecent dir',
                        desc = ' Latest projects',
                        icon = ' ',
                        key = 'p'
                    },
                    {
                        action = 'Telescope find_files',
                        desc = ' Find file',
                        icon = '󰈞 ',
                        key = 'f'
                    },
                    {
                        action = 'qa',
                        desc = ' Exit',
                        icon = '󰩈 ',
                        key = 'q'
                    }
                },
                footer = { 'Welcome to NeoVim' },
                vertical_center = true,
            },
            hide = {
                statusline = false,
                tabline = true,
                winbar = true,
            }
        }

        vim.api.nvim_create_autocmd('FileType', {
            pattern = 'dashboard',
            callback = function()
                vim.opt_local.fillchars:append({ eob = ' ' })
            end,
        })
    end
}
