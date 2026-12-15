return {
    'Evilur/NightOwlsSong.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    lazy = false,
    priority = 1000,
    config = function()
        vim.cmd.colorscheme('night-owls-song')

        ----------------------------
        -- DevIcons Configuration --
        ----------------------------
        local recolor_icons = require('night-owls-song.devicons')

        -- Configure DevIcons --
        local devicons = require('nvim-web-devicons');

        -- Hook function --
        local function hook_recolor(method_name)
            local original = devicons[method_name]
            devicons[method_name] = function(...)
                original(...)
                recolor_icons()
            end
        end

        -- Wrap some devicons methods --
        hook_recolor('setup')
        hook_recolor('refresh')
        hook_recolor('set_icon')
        hook_recolor('set_default_icon')
    end
}
