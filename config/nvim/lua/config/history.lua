-- Create a history directory and files
local history_dir = vim.fn.stdpath('data') .. '/history/'
vim.fn.mkdir(history_dir, 'p')
local files_history = history_dir .. 'files.json'
local dirs_history = history_dir .. 'dirs.json'
local max_entries = 64

-- Function to add a file or a directory to the history
local function save_path(path, type)
    -- Skip some entries
    if not path or path == '' then return end
    if type == 'file' and vim.bo.buftype ~= '' then return end

    -- Get the target file
    local target_file = (type == 'file') and files_history or dirs_history

    -- Normalize the path
    local clean_path = vim.fs.abspath(path):gsub('/+$', '')
    if clean_path == '' then return end

    -- Read the file
    local lines = {}
    if vim.fn.filereadable(target_file) == 1 then
        lines = vim.fn.readfile(target_file)
    end

    -- Add the entries without duplicates
    local new_lines = { clean_path }
    for _, line in ipairs(lines) do
        if line ~= '' and line ~= clean_path and vim.fn.resolve(line) ~= clean_path then
            table.insert(new_lines, line)
            if #new_lines >= max_entries then
                break
            end
        end
    end

    -- Write a new list
    vim.fn.writefile(new_lines, target_file)
end

local group = vim.api.nvim_create_augroup('HistoryTracker', { clear = true })

-- Hooks --
vim.api.nvim_create_autocmd('BufReadPost', {
    group = group,
    callback = function(args)
        if vim.bo[args.buf].buftype ~= '' then return end
        save_path(vim.api.nvim_buf_get_name(args.buf), 'file')
    end,
})
vim.api.nvim_create_autocmd('DirChanged', {
    group = group,
    callback = function(args)
        save_path(args.file, 'dir')
    end,
})
vim.api.nvim_create_autocmd('VimEnter', {
    group = group,
    callback = function()
        local arg = vim.fn.argv(0)
        if arg ~= '' and vim.fn.isdirectory(arg) == 1 then
            save_path(vim.fn.fnamemodify(arg, ':p'), 'dir')
        end
    end,
})

-- Function to get the common path prefix
local function get_common_prefix(paths)
    if #paths == 0 then return '' end

    -- Normalize the current working dir
    local cwd = vim.fs.abspath(vim.fn.getcwd()):gsub('/+$', '')

    -- Add the pwd to the list
    local all_paths = { cwd }
    for _, p in ipairs(paths) do
        table.insert(all_paths, p)
    end

    -- Calc the common prefix
    local prefix = all_paths[1]
    for i = 2, #all_paths do
        while all_paths[i]:sub(1, #prefix) ~= prefix do
            prefix = prefix:sub(1, -2)
            if prefix == '' then return '' end
        end
    end

    -- Slice only by slash
    if prefix == cwd or all_paths[1]:sub(#prefix + 1, #prefix + 1):match('[/\\]') then
        return prefix .. '/'
    end

    -- Return the result
    return prefix:match('^(.*[/\\])') or ''
end

-- Function to select the recent file or directory
local function select_recent(type)
    local filepath = (type == 'file') and files_history or dirs_history
    if vim.fn.filereadable(filepath) == 0 then
        print('History is empty')
        return
    end

    local items = vim.fn.readfile(filepath)
    local prefix = get_common_prefix(items)
    local title = (type == 'file') and 'Recent Files:' or 'Recent Directories:'

    vim.ui.select(items, {
        prompt = title,
        format_item = function(item)
            if prefix ~= '' and item:sub(1, #prefix) == prefix then
                local short = item:sub(#prefix + 1)
                return short ~= '' and short or item
            end
            return item
        end,
    }, function(choice)
        if not choice then return end
        if type == 'file' then vim.cmd.edit(vim.fn.fnameescape(choice))
        else vim.api.nvim_set_current_dir(choice) end
    end)
end

vim.api.nvim_create_user_command('OpenRecent', function(opts)
    local arg = opts.args ~= '' and opts.args or 'file'
    if arg ~= 'file' and arg ~= 'dir' then
        print('Usage: :OpenRecent [file|dir]')
        return
    end
    select_recent(arg)
end, {
    nargs = '?',
    complete = function()
        return { 'file', 'dir' }
    end,
    desc = 'Open recent files or directories from history',
})
