local M = {}

M.options = {}

function M.get_defaults()
  return {
    data_path = vim.fn.stdpath('data') .. '/taches/data.json',
  }
end

function M.setup(opts)
  M.options = vim.tbl_deep_extend('keep', opts or {}, M.get_defaults())
end

return M
