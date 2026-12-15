return {
    'akinsho/bufferline.nvim',
    lazy = false,
    dependencies = 'nvim-tree/nvim-web-devicons',
    version = '*',
    config = function()
        local bufferline = require('bufferline')
        local c = {
            mantle   = '#1e2030',
            text     = '#f4f2fd',
            red      = '#ff4064',
        }
        bufferline.setup {
            options = {
                mode = 'buffers',
                themable = true,
                numbers = 'none',
                close_command = nil,
                right_mouse_command = nil,
                left_mouse_command = nil,
                middle_mouse_command = nil,
                indicator = { style = 'none' },
                modified_icon = ' ',
                left_trunc_marker = '',
                right_trunc_marker = '',
                max_name_length = 18,
                max_prefix_length = 18,
                truncate_names = true,
                tab_size = 0,
                diagnostics = false,
                update_in_insert = true,
                update_on_event = true,
                color_icons = true,
                show_buffer_icons = true,
                show_buffer_close_icons = false,
                show_close_icon = false,
                show_tab_indicators = false,
                show_duplicate_prefix = true,
                duplicates_across_groups = true,
                persist_buffer_sort = false,
                move_wraps_at_ends = true,
                separator_style = { '|', '|' },
                enforce_regular_tabs = false,
                always_show_bufferline = true,
                auto_toggle_bufferline = false,
                hover = { enabled = false },
                sort_by = 'insert_at_end',
                pick = {
                    alphabet = 'jklhgfdsayuionmertcvbpx',
                }
            },
            highlights = {
                fill = {
                    bg = c.mantle,
                },

                background = {
                    bg = c.mantle,
                    fg = c.text,
                },

                buffer_selected = {
                    bg = c.mantle,
                    fg = c.red,
                    sp = c.red,
                    underline = true,
                    bold = true,
                    italic = true,
                },
                buffer_visible = {
                    bg = c.mantle,
                    fg = c.red,
                    sp = c.red,
                    underline = true,
                    bold = true,
                    italic = true,
                },
            }
        }
    end
}
