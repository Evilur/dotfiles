return {
    'folke/persistence.nvim',
    event = 'BufReadPre',
    config = function()
        require("persistence").setup{
            need = 0,
            branch = false,
        }
        vim.api.nvim_create_autocmd('User', {
            pattern = 'PersistenceSavePre',
            callback = function()
                    vim.cmd('Neotree close')
            end,
        })
        vim.api.nvim_create_autocmd('User', {
            pattern = 'PersistenceLoadPost',
            callback = function()
                vim.cmd('Neotree filesystem')
            end,
        })
    end
}
