return {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = function(plugin)
        vim.opt.rtp:prepend(plugin.dir)
        vim.fn["mkdp#util#install"]()
    end,
    init = function()
        vim.g.mkdp_filetypes = { "markdown" }
        vim.g.mkdp_auto_close = 1
        vim.g.mkdp_browser = "" -- usa il browser di default del sistema
    end,
    ft = { "markdown" },
}
