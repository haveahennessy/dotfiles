return {
  "neovim/nvim-lspconfig",
  config = function()
    vim.lsp.config["zls"].settings = {
      zls = {},
    }

    vim.lsp.enable("rust_analyzer")
    vim.lsp.enable("sourcekit")
    vim.lsp.enable("slang_server")
    vim.lsp.enable("lua_ls")
    vim.lsp.enable("zls")
  end,
}
