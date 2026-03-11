return {
  'rose-pine/neovim',
  priority = 1000,
  name = 'rose-pine',
  config = function()
    ---@diagnostic disable-next-line: missing-fields
    require('rose-pine').setup {
      variant = 'auto',
    }
    vim.cmd 'colorscheme rose-pine'
  end,
}
