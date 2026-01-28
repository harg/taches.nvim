local config = require('taches.config')

local M = {}

M.taches_win = nil
M.titles_buf = nil

-- Create the buffer if not already created and focus
function M.open_titles_buf()
  M.titles_buf = vim.api.nvim_create_buf(true, false)
  vim.api.nvim_win_set_buf(0, M.titles_buf)
  M.taches_win = vim.api.nvim_get_current_win()
  vim.api.nvim_buf_set_name(M.titles_buf, 'Todos')
  vim.api.nvim_set_option_value('number', false, { scope = 'local' })
  vim.api.nvim_set_option_value('signcolumn', 'yes:2', { scope = 'local' })

  -- TODO: check if a buffer with the same name already exists
end

function M.lock_titles_buf()
  vim.api.nvim_set_option_value('modifiable', false, { buf = M.titles_buf })
  vim.api.nvim_set_option_value('modified', false, { buf = M.titles_buf }) -- get rid of [+]
end

return M
