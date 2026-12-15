return {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    opts = {},
    config = function()
        require('ibl').setup {
            indent = { char = '|' },
            scope = { enabled = false },
            exclude = {
                filetypes = {
                    'dashboard',
                    'neo-tree'
                }
            },
        }
    end
}
