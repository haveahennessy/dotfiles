return {
  {
    'neovim/nvim-lspconfig',
    opts = {
      diagnostics = {
        virtual_text = {
          -- Truncate diagnostic messages to the first line.
          format = function(diagnostic)
            local new_line_location = diagnostic.message:find '\n'

            if new_line_location ~= nil then
              return diagnostic.message:sub(1, new_line_location)
            else
              return diagnostic.message
            end
          end,
        },
      },
      format = {
        -- `arc lint` can take a bit to run.
        timeout_ms = 2500,
      },
    },
  },

  {
    dir = '~/fbsource/fbcode/editor_support/nvim',
    name = 'meta.nvim',
  },
}
