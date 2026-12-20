local group = vim.api.nvim_create_augroup('SmartTerminal', { clear = true })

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

vim.api.nvim_create_user_command('Terminal', function(opts)
    smart_terminal(opts.args)
end, { nargs = '*' })

local abbreviations = { 'te', 'ter', 'term', 'termi', 'termin', 'termina', 'terminal' }
for _, abbr in ipairs(abbreviations) do
    vim.keymap.set('ca', abbr, function()
        if vim.fn.getcmdtype() == ':' and vim.fn.getcmdline():match('^%s*' .. abbr .. '$') then
            return 'Terminal'
        end
        return abbr
    end, { expr = true })
end
