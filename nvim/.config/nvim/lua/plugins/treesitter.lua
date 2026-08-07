return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
        vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'fennel' },
        callback = function() vim.treesitter.start() end,
        })
    end
}
