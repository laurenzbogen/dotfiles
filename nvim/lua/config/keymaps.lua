vim.keymap.set('i', '<CR>', function()
    if vim.fn.pumvisible() == 1 then
        return '<C-e><CR>' -- dismiss popup, then newline
    end
    return '<CR>'
end, { noremap = true, expr = true })

-- vim.keymap.set('n', '-', '<cmd>Ex<cr>')

vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = 'Go to declaration' })
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'References' })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Hover docs' })
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'Rename' })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code action' })
vim.keymap.set('n', '<leader>gf', vim.lsp.buf.format, { desc = 'Format' })

vim.keymap.set('t', '<esc><esc>', '<c-\\><c-n>')
vim.keymap.set('n', '<leader>so', '<cmd>so /Users/laurenzbogen/.config/nvim/init.lua<cr>')
