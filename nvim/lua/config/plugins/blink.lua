vim.pack.add({
    {
        src = "https://github.com/saghen/blink.cmp",
        -- version = "v1.*",
    },
    {
        src = "https://github.com/saghen/blink.lib"
    }
    -- { src = "https://github.com/rafamadriz/friendly-snippets" },
})

vim.cmd("packadd blink.cmp")

require("blink.cmp").setup({
    sources = {
        default = { "lsp", "path", "snippets", "buffer" },
    },
})
