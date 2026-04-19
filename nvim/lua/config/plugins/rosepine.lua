vim.pack.add({
    {src = "https://github.com/rose-pine/neovim"}
})

require("rose-pine").setup {
    variant = "moon",
    dark_variant = "moon",
    styles = {
        bold = false,
        italic = true,
        transparency = true
    }
}

vim.cmd("colorscheme rose-pine")

