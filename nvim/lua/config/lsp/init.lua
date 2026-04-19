vim.pack.add {
    { src = 'https://github.com/neovim/nvim-lspconfig' },
}

vim.lsp.enable({
    'lua_ls',
    'rust_analyzer',
    'basedpyright',
})

require('config.lsp.vue_ls')
