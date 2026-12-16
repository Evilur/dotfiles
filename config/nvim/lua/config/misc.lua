-- Clear the document before saving --
vim.api.nvim_create_autocmd('BufWritePre', {
    pattern = '*',
    callback = function()
        -- Save cursor position
        local pos = vim.api.nvim_win_get_cursor(0)

        -- Delete spaces at the end of lines
        vim.cmd([[%s/\s\+$//e]])

        -- Delete last blank line
        if vim.api.nvim_buf_get_lines(0, -2, -1, false)[1] == '' then
            vim.api.nvim_buf_set_lines(0, -2, -1, false, {})
        end

        -- Set the old cursor position
        vim.api.nvim_win_set_cursor(0, pos)
    end
})

-- Smart terminal opener --
local function smart_terminal(args)
    local cmd_args = (args and args ~= '') and (' ' .. args) or ''
    if vim.bo.filetype == 'neo-tree' or vim.bo.buftype ~= '' then
        vim.cmd('wincmd l')
        if vim.bo.filetype == 'neo-tree' or vim.bo.buftype ~= '' then
            vim.cmd('rightbelow vnew')
        end
    end
    if vim.bo.modified then
        vim.cmd('tabnew | terminal' .. cmd_args)
    else
        vim.cmd('terminal' .. cmd_args)
    end
end
vim.api.nvim_create_user_command('SmartTerm', function(opts)
    smart_terminal(opts.args)
end, { nargs = '*' })
local abbreviations = { 'te', 'ter', 'term', 'termi', 'termin', 'termina', 'terminal' }
for _, abbr in ipairs(abbreviations) do
  vim.keymap.set('ca', abbr, function()
    if vim.fn.getcmdtype() == ':' and vim.fn.getcmdline():match('^%s*' .. abbr .. '$') then
      return 'SmartTerm'
    end
    return abbr
  end, { expr = true })
end
