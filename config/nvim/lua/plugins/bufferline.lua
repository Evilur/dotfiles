return {
    'akinsho/bufferline.nvim',
    lazy = false,
    dependencies = 'nvim-tree/nvim-web-devicons',
    version = '*',
    config = function()
        local bufferline = require('bufferline')
        bufferline.setup {
            options = {
                mode = 'buffers ',
                themable = true,
                numbers = 'ordinal',
                close_command = nil,
                right_mouse_command = nil,
                left_mouse_command = nil,
                middle_mouse_command = nil,
                indicator = { style = 'underline' },
                modified_icon = ' ',
                left_trunc_marker = ' ',
                right_trunc_marker = ' ',
                max_name_length = 18,
                max_prefix_length = 18,
                truncate_names = true,
                tab_size = 0,
                diagnostics = false,
                update_in_insert = true,
                update_on_event = true,
                diagnostics_indicator = function(count, level, diagnostics_dict, context)
                    return '('..count..')'
                end,
                offsets = {
                    {
                        filetype = 'neo-tree',
                        text = 'NeoTree',
                        text_align = 'center',
                        highlight = 'Directory',
                        separator = true
                    }
                },
                color_icons = true,
                show_buffer_icons = true,
                show_buffer_close_icons = false,
                show_close_icon = false,
                show_tab_indicators = true,
                show_duplicate_prefix = true,
                duplicates_across_groups = true,
                persist_buffer_sort = false,
                move_wraps_at_ends = true,
                separator_style = 'thin',
                enforce_regular_tabs = false,
                always_show_bufferline = true,
                auto_toggle_bufferline = false,
                hover = { enabled = false },
                sort_by = 'insert_at_end',
                pick = {
                    alphabet = 'jklhgfdsayuionmertcvbpx',
                },
            }
        }
    end
}
