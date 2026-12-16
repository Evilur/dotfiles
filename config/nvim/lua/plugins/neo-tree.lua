return {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'MunifTanjim/nui.nvim',
        'nvim-tree/nvim-web-devicons',
    },
    lazy = false,
    config = function()
        local NEOTREE_WIDTH = 36
        local neo_tree = require('neo-tree')
        neo_tree.setup({
            sources = {
                'filesystem',
                'buffers',
                'git_status',
                'document_symbols',
            },
            add_blank_line_at_top = false,
            auto_clean_after_session_restore = true,
            clipboard = { sync = 'none' },
            close_if_last_window = false,
            default_source = 'filesystem',
            enable_diagnostics = true,
            enable_git_status = true,
            enable_modified_markers = true,
            enable_opened_markers = false,
            enable_refresh_on_write = true,
            enable_cursor_hijack = false,
            git_status_async = false,
            git_status_scope_to_path = false,
            hide_root_node = false,
            retain_hidden_root_indent = false,
            keep_altfile = false,
            log_level = vim.log.levels.INFO,
            log_to_file = false,
            open_files_in_last_window = true,
            open_files_do_not_replace_types = { 'dashboard' },
            open_files_using_relative_paths = false,
            popup_border_style = '',
            resize_timer_interval = -1,
            sort_case_insensitive = false,
            sort_function = nil,
            use_popups_for_input = true,
            use_default_mappings = false,
            trash = { command = nil },
            source_selector = {
                winbar = true,
                statusline = false,
                show_scrolled_off_parent_node = false,
                sources = {
                    {
                        source = 'filesystem',
                        display_name = '󰉓 Files'
                    },
                    {
                        source = 'buffers',
                        display_name = '󰈚 Tabs'
                    },
                    {
                        source = 'git_status',
                        display_name = '󰊢 Git'
                    },
                    {
                        source = 'document_symbols',
                        display_name = '󰊄 Asm'
                    }
                },
                content_layout = 'center',
                tabs_layout = 'equal',
                truncation_character = '…',
                tabs_min_width = nil,
                tabs_max_width = nil,
                padding = 0,
                separator = { left = ' ', right = ' ' },
                separator_active = { left= '', right = ''  },
                show_separator_on_edge = true,
                highlight_tab = 'NeoTreeTabInactive',
                highlight_tab_active = 'NeoTreeTabActive',
                highlight_background = 'NeoTreeTabInactive',
                highlight_separator = 'NeoTreeTabSeparatorInactive',
                highlight_separator_active = 'NeoTreeTabSeparatorActive',
            },
            default_component_configs = {
                container = {
                    enable_character_fade = false,
                    width = '100%',
                    right_padding = 0,
                },
                diagnostics = {
                    symbols = {
                        hint  = 'H',
                        info  = 'I',
                        warn  = 'W',
                        error = 'E',
                    },
                    highlights = {
                        hint  = 'NeoTreeDiagnosticSignHint',
                        info  = 'NeoTreeDiagnosticSignInfo',
                        warn  = 'NeoTreeDiagnosticSignWarn',
                        error = 'NeoTreeDiagnosticSignError',
                    },
                },
                indent = {
                    indent_size = 2,
                    padding = 0,
                    with_markers = true,
                    indent_marker = '│',
                    last_indent_marker = '└',
                    highlight = 'NeoTreeIndentMarker',
                    with_expanders = nil,
                },
                icon = {
                    folder_closed = '󰉋',
                    folder_open = '󰝰',
                    folder_empty = '',
                    folder_empty_open = '',
                    selected = '󰐾',
                    use_filtered_colors = true,
                    default = '*',
                    highlight = 'NeoTreeFileIcon',
                    provider = function(icon, node, state)
                        if node.type == 'file' or node.type == 'terminal' then
                            local success, web_devicons = pcall(require, 'nvim-web-devicons')
                            local name = node.type == 'terminal' and 'terminal' or node.name
                            if success then
                                local devicon, hl = web_devicons.get_icon(name)
                                icon.text = devicon or icon.text
                                icon.highlight = hl or icon.highlight
                            end
                        end
                    end
                },
                modified = {
                    symbol = '[+] ',
                    highlight = 'NeoTreeModified',
                },
                name = {
                    trailing_slash = false,
                    highlight_opened_files = false,
                    use_filtered_colors = true,
                    use_git_status_colors = true,
                    highlight = 'NeoTreeFileName',
                    show_sort_icon = true,
                },
                git_status = {
                    symbols = {
                        -- Change type
                        added     = '',
                        deleted   = '',
                        modified  = '',
                        renamed   = '',
                        -- Status type
                        untracked = '',
                        ignored   = '',
                        unstaged  = '󰄱',
                        staged    = '',
                        conflict  = '',
                    },
                    align = 'right',
                },
                file_size = { enabled = false },
                type = { enabled = false },
                last_modified = { enabled = false },
                created = { enabled = false },
                symlink_target = { enabled = false },
            },
            window = {
                position = 'left',
                width = NEOTREE_WIDTH,
                auto_expand_width = false,
                insert_as = 'child',
                mapping_options = {
                    noremap = true,
                    nowait = true,
                },
                mappings = {
                    ['v'] = {
                        'quick_jump',
                        config = {
                            on_jump = 'open_or_toggle',
                            jump_labels = 'jfkdlsahgnuvrbytmiceoxwpqz',
                        }
                    },
                    ['<Tab>'] = 'select',
                    ['<C-S-i>'] = 'invert_selection',
                    ['<C-;>'] = 'clear_selection',
                    ['l'] = 'open',
                    ['<esc>'] = 'cancel',
                    ['P'] = {
                        'toggle_preview',
                        config = {
                            use_float = true,
                            use_snacks_image = true,
                            use_image_nvim = true,
                            title = 'Preview'
                        }
                    },
                    ['<C-f>'] = 'focus_preview',
                    ['z'] = 'expand_all_subnodes',
                    ['Z'] = 'close_all_subnodes',
                    ['R'] = 'refresh',
                    ['a'] = {
                        'add',
                        config = { show_path = 'relative', }
                    },
                    ['A'] = 'add_directory',
                    ['d'] = 'delete',
                    ['r'] = 'rename',
                    ['y'] = 'copy_to_clipboard',
                    ['x'] = 'cut_to_clipboard',
                    ['p'] = 'paste_from_clipboard',
                    ['<C-r>'] = 'clear_clipboard',
                    ['c'] = 'copy',
                    ['m'] = 'move',
                    ['?'] = 'show_help',
                    ['<'] = 'prev_source',
                    ['>'] = 'next_source',
                },
            },
            filesystem = {
                window = {
                    mappings = {
                        ['h'] = 'toggle_hidden',
                        ['/'] = 'filter_on_submit',
                        ['f'] = 'filter_on_submit',
                        ['<C-x>'] = 'clear_filter',
                        ['[g'] = 'prev_git_modified',
                        [']g'] = 'next_git_modified',
                        ['i'] = 'show_file_details',
                        ['b'] = 'rename_basename',
                        ['o'] = { 'show_help', nowait = true, config = { title = 'Order by', prefix_key = 'o' }},
                        ['oc'] = { 'order_by_created', nowait = false },
                        ['od'] = { 'order_by_diagnostics', nowait = false },
                        ['og'] = { 'order_by_git_status', nowait = false },
                        ['om'] = { 'order_by_modified', nowait = false },
                        ['on'] = { 'order_by_name', nowait = false },
                        ['os'] = { 'order_by_size', nowait = false },
                        ['ot'] = { 'order_by_type', nowait = false },
                    },
                },
                async_directory_scan = 'never',
                scan_mode = 'deep',
                bind_to_cwd = true,
                check_gitignore_in_search = true,
                filtered_items = {
                    visible = false,
                    force_visible_in_empty_folder = false,
                    children_inherit_highlights = true,
                    show_hidden_count = false,
                    hide_dotfiles = true,
                    hide_gitignored = true,
                    hide_ignored = true,
                    hide_hidden = true,
                },
                find_by_full_path_words = false,
                group_empty_dirs = false,
                search_limit = 50,
                follow_current_file = {
                    enabled = false,
                    leave_dirs_open = false,
                },
                hijack_netrw_behavior = 'open_default',
                use_libuv_file_watcher = false,
                -- instead of relying on nvim autocmd events.
            },
            buffers = {
                bind_to_cwd = true,
                follow_current_file = {
                    enabled = true,
                    leave_dirs_open = false,
                },
                group_empty_dirs = false,
                show_unloaded = false,
                terminals_first = true,
                window = {
                    mappings = {
                        ['d'] = 'buffer_delete',
                        ['o'] = { 'show_help', nowait = true, config = { title = 'Order by', prefix_key = 'o' }},
                        ['oc'] = { 'order_by_created', nowait = false },
                        ['od'] = { 'order_by_diagnostics', nowait = false },
                        ['om'] = { 'order_by_modified', nowait = false },
                        ['on'] = { 'order_by_name', nowait = false },
                        ['os'] = { 'order_by_size', nowait = false },
                        ['ot'] = { 'order_by_type', nowait = false },
                    },
                },
            },
            git_status = {
                window = {
                    mappings = {
                        ['A'] = 'git_add_all',
                        ['gu'] = 'git_unstage_file',
                        ['gU'] = 'git_undo_last_commit',
                        ['ga'] = 'git_add_file',
                        ['gt'] = 'git_toggle_file_stage',
                        ['gr'] = 'git_revert_file',
                        ['gc'] = 'git_commit',
                        ['gp'] = 'git_push',
                        ['gl'] = 'git_pull',
                        ['gg'] = 'git_commit_and_push',
                        ['o'] = { 'show_help', nowait = true, config = { title = 'Order by', prefix_key = 'o' }},
                        ['oc'] = { 'order_by_created', nowait = false },
                        ['od'] = { 'order_by_diagnostics', nowait = false },
                        ['om'] = { 'order_by_modified', nowait = false },
                        ['on'] = { 'order_by_name', nowait = false },
                        ['os'] = { 'order_by_size', nowait = false },
                        ['ot'] = { 'order_by_type', nowait = false },
                    },
                },
            },
            document_symbols = {
                follow_cursor = true,
                follow_tree_cursor = true,
                client_filters = 'first',
                ignore_symbols = {},
                renderers = {
                    root = {
                        {'indent'},
                        {'icon', default='C' },
                        {'name', zindex = 10},
                    },
                    symbol = {
                        {'indent', with_expanders = true},
                        {'kind_icon', default='?' },
                        {'container',
                            content = {
                                {'name', zindex = 10},
                                {'kind_name', zindex = 20, align = 'right'},
                            }
                        }
                    },
                },
                window = {
                    mappings = {
                        ['l'] = 'toggle_node',
                    },
                },
                kinds = {
                    Unknown = { icon = '?', hl = '' },
                    Root = { icon = '', hl = 'NeoTreeRootName' },
                    File = { icon = '󰈙', hl = 'Tag' },
                    Module = { icon = '', hl = 'Exception' },
                    Namespace = { icon = '󰌗', hl = 'Include' },
                    Package = { icon = '󰏖', hl = 'Label' },
                    Class = { icon = '󰌗', hl = 'Include' },
                    Method = { icon = '', hl = 'Function' },
                    Property = { icon = '󰆧', hl = '@property' },
                    Field = { icon = '', hl = '@field' },
                    Constructor = { icon = '', hl = '@constructor' },
                    Enum = { icon = '󰒻', hl = '@number' },
                    Interface = { icon = '', hl = 'Type' },
                    Function = { icon = '󰊕', hl = 'Function' },
                    Variable = { icon = '', hl = '@variable' },
                    Constant = { icon = '', hl = 'Constant' },
                    String = { icon = '󰀬', hl = 'String' },
                    Number = { icon = '󰎠', hl = 'Number' },
                    Boolean = { icon = '', hl = 'Boolean' },
                    Array = { icon = '󰅪', hl = 'Type' },
                    Object = { icon = '󰅩', hl = 'Type' },
                    Key = { icon = '󰌋', hl = 'Key' },
                    Null = { icon = '', hl = 'Constant' },
                    EnumMember = { icon = '', hl = 'Number' },
                    Struct = { icon = '󰌗', hl = 'Type' },
                    Event = { icon = '', hl = 'Constant' },
                    Operator = { icon = '󰆕', hl = 'Operator' },
                    TypeParameter = { icon = '󰊄', hl = 'Type' },
                    TypeAlias = { icon = ' ', hl = 'Type' },
                    Parameter = { icon = ' ', hl = '@parameter' },
                    StaticMethod = { icon = '󰠄 ', hl = 'Function' },
                    Macro = { icon = ' ', hl = 'Macro' },
                },
            },
        })

        local function fix_neotree_layout()
            local cur_win = vim.api.nvim_get_current_win()
            local neotree_win = nil

            -- Find the neotree window
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                if vim.api.nvim_win_get_config(win).relative == "" then
                    local buf = vim.api.nvim_win_get_buf(win)
                    if vim.bo[buf].filetype == "neo-tree" then
                        neotree_win = win
                        break
                    end
                end
            end

            if not neotree_win then
                return
            end

            vim.api.nvim_set_current_win(neotree_win)
            vim.cmd("wincmd H") -- Переместить окно на всю высоту в крайний левый край
            vim.api.nvim_win_set_width(neotree_win, NEOTREE_WIDTH)

            if vim.api.nvim_win_is_valid(cur_win) and cur_win ~= neotree_win then
                vim.api.nvim_set_current_win(cur_win)
            end

            pcall(function()
                require("neo-tree.sources.manager").refresh("filesystem")
            end)
        end

        local group = vim.api.nvim_create_augroup('NeoTreeResize', { clear = true })

        vim.api.nvim_create_autocmd('WinResized', {
            group = group,
            callback = function()
                for _, win in ipairs(vim.v.event.windows) do
                    local buf = vim.api.nvim_win_get_buf(win)
                    if vim.bo[buf].filetype == 'neo-tree' then
                        require('neo-tree.sources.manager').refresh('filesystem')
                        break
                    end
                end
            end,
        })

        vim.api.nvim_create_autocmd('DirChanged', {
            group = group,
            callback = function()
                vim.cmd('only')
                vim.cmd('Neotree show')
                vim.cmd('Neotree focus')
                vim.cmd('Neotree current')
                local neotree_buf = vim.api.nvim_get_current_buf()
                for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    if buf ~= neotree_buf and vim.api.nvim_buf_is_valid(buf) then
                        pcall(vim.api.nvim_buf_delete, buf, { force = true })
                    end
                end
            end,
        })

        vim.api.nvim_create_autocmd({ 'WinNew', 'WinClosed' }, {
            group = group,
            callback = function()
                vim.schedule(fix_neotree_layout)
            end,
        })
    end
}
