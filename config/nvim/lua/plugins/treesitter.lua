return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require('nvim-treesitter').setup {
            highlight = {
                enable = true,
            },
            indent = {
                enable = true
            }
        }
        require('nvim-treesitter').install {
            'asm',
            'awk',
            'bash',
            'c',
            'cmake',
            'cpp',
            'c_sharp',
            'css',
            'csv',
            'desktop',
            'diff',
            'dockerfile',
            'doxygen',
            'gitattributes',
            'gitcommit',
            'gitignore',
            'git_config',
            'git_rebase',
            'go',
            'gpg',
            'html',
            'html_tags',
            'htmldjango',
            'http',
            'hyprlang',
            'ini',
            'java',
            'javadoc',
            'javascript',
            'jq',
            'jsdoc',
            'json',
            'json5',
            'kitty',
            'make',
            'markdown',
            'markdown_inline',
            'nginx',
            'ninja',
            'passwd',
            'printf',
            'python',
            'qmljs',
            'regex',
            'requirements',
            'robot',
            'robots_txt',
            'rust',
            'sql',
            'ssh_config',
            'toml',
            'tsv',
            'tsx',
            'typescript',
            'vue',
            'wxml',
            'xml',
            'xresources',
            'yaml',
            'zig',
            'zsh'
        }
        vim.api.nvim_create_autocmd('FileType', {
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end
}
