local config = require('taches.config')

local M = {}

function M.setup(opts)
  config.setup(opts or {})

  vim.api.nvim_create_user_command('Taches', function()
    M.open()
  end, {})
end

function M.open()
  local ui = require('taches.ui')
  ui.open_titles_buf()
  ui.lock_titles_buf()
end

return M
